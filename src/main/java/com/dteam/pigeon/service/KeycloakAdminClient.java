package com.dteam.pigeon.service;

import com.dteam.pigeon.enums.SecurityRole;
import com.dteam.pigeon.exception.keycloak.ClientAppRepresentationNotFoundException;
import com.dteam.pigeon.exception.keycloak.KCServerConnexionException;
import com.dteam.pigeon.exception.keycloak.UserRepresentationNotFoundException;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;
import com.dteam.pigeon.service.util.CustomMapper;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;
import javax.annotation.PostConstruct;
import javax.ws.rs.core.Response;
import org.apache.commons.lang3.tuple.ImmutablePair;
import org.keycloak.admin.client.Keycloak;
import org.keycloak.admin.client.resource.RealmResource;
import org.keycloak.admin.client.resource.RoleScopeResource;
import org.keycloak.admin.client.resource.UserResource;
import org.keycloak.admin.client.resource.UsersResource;
import org.keycloak.representations.idm.CredentialRepresentation;
import org.keycloak.representations.idm.RoleRepresentation;
import org.keycloak.representations.idm.UserRepresentation;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

@Service
public class KeycloakAdminClient {

    private static Logger log = LoggerFactory.getLogger(KeycloakAdminClient.class);

    Keycloak keycloak = null;
    RealmResource realmResource = null;
    UsersResource usersResource = null;

    @Value("${keycloak.realm}")
    private String realm;

    @Value("${keycloak.resource}")
    private String clientId;

    @Autowired
    private KeycloakService keycloakService;

    @PostConstruct
    public void init() {
        keycloak = keycloakService.getInstance();
        getUsersResource();
    }

    // Get realm
    public RealmResource getRealmResource() throws KCServerConnexionException {
        if (keycloak == null) {
            throw new KCServerConnexionException("Realm Resource ...");
        }
        log.info("Realm : " + keycloak.realms().realm(realm).toString());
        realmResource = keycloak.realm(this.realm);
        return realmResource;
    }

    // Get users
    public UsersResource getUsersResource() {
        if (realmResource == null) {
            try {
                getRealmResource();
            } catch (KCServerConnexionException e) {
                log.error("Error when getting users resource");
            }
        }
        usersResource = realmResource.users();
        return usersResource;
    }

    /***
     * Retrieve a user by UUID
     * @param uuid
     * @return the correspondent UserRepresentation or a new empty one as fallback
     */
    public UserRepresentation findUserByUUID(String uuid) {
        Optional<UserResource> userResource = Optional.of(getUsersResource().get(uuid));
        /**
         *  Todo : Enhance Exception handling with fallback
         */
        UserRepresentation userRepresentationFallback = new UserRepresentation();
        if (userResource.isPresent()) {
            try {
                Optional.of(userResource.get().toRepresentation()).orElseThrow(() -> new UserRepresentationNotFoundException(String.format("User with UUID : %s not found!", uuid).toString()));
            } catch (javax.ws.rs.NotFoundException ex) {
                log.error("{}:findUserByUUID {}", this.getClass().getCanonicalName(), ex.getMessage());
                return userRepresentationFallback;
            } catch (UserRepresentationNotFoundException e) {
                log.error("{}:findUserByUUID {}", this.getClass().getCanonicalName(), e.getMessage());
            }
        }
        return userResource.get().toRepresentation();
    }

    /***
     * Create User with eventual Credential (basically password credential)
     * @param userToAdd : The User representation in the KC terminology
     * @param credentialRepresentation : The Credential representation in the KC terminology
     * @return the new UserRepresentation after has been created successfully
     */
    public UserRepresentation addUserWithCredentials(UserRepresentation userToAdd, CredentialRepresentation credentialRepresentation) {
        if (credentialRepresentation != null) {
            // Define password credential
            credentialRepresentation.setTemporary(false);
            credentialRepresentation.setType(CredentialRepresentation.PASSWORD);
            // Set password credential
            userToAdd.setCredentials(Arrays.asList(credentialRepresentation));
        }

        // Create user (requires manage-users role)
        Response response = usersResource.create(userToAdd);
        if (response != null) {
            log.info("Repsonse Code: " + response.getStatusInfo());
            if (response.getStatusInfo().equals(Response.Status.CREATED)) {
                log.info("Repsonse Location: " + response.getLocation());
            }
        }
        // Todo : resolve Conflict response code
        // Todo : retrieve created userId from response Uri path
        // Refer @ https://issues.jboss.org/browse/KEYCLOAK-4255
        StringBuilder builder = new StringBuilder();
        if (usersResource != null) {
            usersResource.list()
                    .stream()
                    .map(ur -> new ImmutablePair<>(ur.getUsername(), ur.getId()))
                    .filter(pair -> userToAdd.getUsername().equalsIgnoreCase(pair.getKey().toString()))
                    .forEach(pair -> {
                        log.info("{}:{} \n", pair.getKey(), pair.getValue());
                        builder.append(pair.getValue().toString());
                    });
        }
        String createdUserId = builder.toString();

        String userId = (response.getLocation() == null) ? createdUserId : response.getLocation().getPath().replaceAll(".*/([^/]+)$", "$1");

        // add realm roles
        addRealmRolesToUser(userId, userToAdd.getRealmRoles());

        // add client roles if there are any
        if (userToAdd.getClientRoles() != null && userToAdd.getClientRoles().containsKey(clientId))
            addClientRolesToUser(userId, this.clientId, userToAdd.getClientRoles().get(clientId));

        log.info("User created with userId: {} \n", userId);
        return findUserByUUID(userId);
    }

    public UserRepresentation updateUserWithCredentials(UserRepresentation userToUpdate, CredentialRepresentation credentialRepresentation) {
        String userId = (userToUpdate.getId() == null || userToUpdate.getId().isEmpty()) ? usersResource.search(userToUpdate.getUsername()).get(0).getId() : userToUpdate.getId();
        UserResource userResource = realmResource.users().get(userId);

        UserRepresentation userBeforeUpdate = userResource.toRepresentation();
        if (credentialRepresentation != null) {
            // Define password credential
            credentialRepresentation.setTemporary(false);
            credentialRepresentation.setType(CredentialRepresentation.PASSWORD);
            // Set password credential
            userBeforeUpdate.setCredentials(Arrays.asList(credentialRepresentation));
        }

        userBeforeUpdate = CustomMapper.customMap(userToUpdate);
        userResource.update(userBeforeUpdate);
        log.info("User updated with basic infos ! \n");
        return findUserByUUID(userId);
    }

    /**
     * Add Realm roles to an user
     *
     * @param uuid  User Id
     * @param roles List of roles in their String representation
     * @return the UserRepresentation after update
     */
    public void addRealmRolesToUser(String uuid, List<String> roles) {
        // Retrieve User
        UserRepresentation user = this.findUserByUUID(uuid);
        UserResource userResource = realmResource.users().get(uuid);

        // Get realm role (requires view-realm role)
        List<RoleRepresentation> rolesRepresentationsToAdded = roles.stream()
                .map(r -> {
                    RoleRepresentation rp = realmResource.roles().get(r).toRepresentation();
                    return rp;
                })
                .collect(Collectors.toList());
        // Assign realm role to user
        /*
         * TODO: can be done with the following
         user.setRealmRoles(roles);
         userResource.update(user);
        */
        userResource.roles().realmLevel().add(rolesRepresentationsToAdded);
        log.info("User updated with Realm Roles {} \n", roles);
    }

    /**
     * Add Client roles to an user
     *
     * @param uuid     User Id
     * @param clientId AppClient Id
     * @param roles    List of roles in their String representation
     * @return the UserRepresentation after update
     */
    public void addClientRolesToUser(String uuid, String clientId, List<String> roles) {
        // Retrieve Client
        findClientAppByUUID(clientId);
        // Retrieve User
        UserRepresentation user = this.findUserByUUID(uuid);
        UserResource userResource = realmResource.users().get(uuid);
        // Get client level role (requires view-clients role)
        List<RoleRepresentation> rolesRepresentationsToAdded = roles.stream()
                .map(r -> {
                    RoleRepresentation rp = realmResource.clients().get(clientId).roles().get(r).toRepresentation();
                    return rp;
                })
                .collect(Collectors.toList());
        // Assign client role to user
        /*
         * TODO: can be done with the following
        HashMap<String, List<String>> clientRoles = new HashMap<>();
        clientRoles.put(clientId, roles);
        user.setClientRoles();
        */
        RoleScopeResource roleScopeResource = userResource.roles().clientLevel(clientId);
        roleScopeResource.add(rolesRepresentationsToAdded);
        log.info("User updated with Client Roles\n");
    }

    /**
     * Delete a user bu UUID
     *
     * @param uuid Check log if remove fail
     * @return Remove Status : True/False
     */
    // Delete User
    public boolean deleteUserByUUID(String uuid) {
        if (this.findUserByUUID(uuid).getId() == null || this.findUserByUUID(uuid).getId().isEmpty()) {
            try {
                throw new UserRepresentationNotFoundException("User not found!");
            } catch (UserRepresentationNotFoundException e) {
                log.error("{}:deleteUserByUUID: {}", this.getClass().getCanonicalName(), e.getMessage());
            }
            return false;
        }
        Response.StatusType status = usersResource.delete(uuid).getStatusInfo();
        if (status.getStatusCode() == Response.Status.NO_CONTENT.getStatusCode()) {
            log.info("User has been removed ! \n");
        } else {
            log.error("Failed to remove user , Reason : {} \n", status.getReasonPhrase());
        }
        return status.getStatusCode() == Response.Status.NO_CONTENT.getStatusCode();
    }

    /**
     * Check if ClientApp exist
     *
     * @param clientId ClientApp UUID
     * @return
     */
    private boolean findClientAppByUUID(String clientId) {
        if (realmResource.clients().get(clientId) == null) {
            try {
                throw new ClientAppRepresentationNotFoundException(String.format("Client with UUID : %s not found!", clientId).toString());
            } catch (ClientAppRepresentationNotFoundException e) {
                log.error("{}:findClientAppByUUID {}", this.getClass().getCanonicalName(), e.getMessage());
            }
            return false;
        }
        return true;
    }

    public UserRepresentation mapAppUserToKeycloakRepresentation(Profile user) {
        boolean nonExistingUser = false;
        UserRepresentation destination = getUsersResource().search(user.getEmail()).stream().findFirst().orElse(null);
        if (destination == null) {
            destination = new UserRepresentation();
            nonExistingUser = true;
        }

        destination.setUsername(user.getUsername());
        destination.setFirstName(user.getName());

        if (user instanceof UserProfile) {
            UserProfile userProfile = (UserProfile) user;
            destination.setLastName(userProfile.getLastName());
        }

        destination.setEmail(user.getEmail());

        if (nonExistingUser) {
            // add roles to the new user
            if (user instanceof UserProfile) {
                destination.setRealmRoles(Arrays.asList(SecurityRole.USER.getName()));
            } else if (user instanceof DelivererProfile) {
                destination.setRealmRoles(Arrays.asList(SecurityRole.DELIVERER.getName()));
            }
        }

        // must be set - user is disabled by default
        destination.setEnabled(true);
        return destination;
    }

}