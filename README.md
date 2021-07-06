# Run app in test environment

Below are steps needed to run the app locally using Docker.

### Step 1. Install tools

Tools that are necessary for running the app:

- Docker
- Maven
- JDK 11

### Step 2. Edit /etc/hosts

Since the app is behind reverse proxy, resolving hosts by name is needed. 
Edit the `/etc/hosts` and add the following two lines:

```
127.0.0.1 pigeon-local-rest.com
127.0.0.1 keycloak-local.com
``` 

### Step 3. Create resource directories

Resources such as images should be stored on the file system, 
so directories need to be created:

```
mkdir -p ~/pigeon-resources/images/profiles
mkdir -p ~/pigeon-resources/images/deliveries
mkdir -p ~/pigeon-resources/thumbnails/profiles
mkdir -p ~/pigeon-resources/thumbnails/deliveries
```

Then change `.env` accordingly:

```
RESOURCE_DIR=/full/path/to/pigeon-resources/
```

This tells the application where to store and look for image resources.

For binding the **Keycloak Pigeon theme** take `/resources/keycloak-themes/pigeon` from the project, 
put it somehere on your file system and edit `KEYCLOAK_THEME_PATH` in the `.env` accordingly.

### Step 4. Run the script

Script is `run.sh` and is contained in the root of the project. Run `sh run.sh --build` 
when running for the first time or after `git pull` when there are some changes.
Otherwise run `sh run.sh`.

# Accessing Keycloak admin console

In testing keycloak admin console shouldn't be necessary as the endpoints 
for creating the users are implemented in the app itself. For acessing admin console 
in the browser type: 

```
    http://keycloak-local.com/auth/
```

Username and password for test admin are `keycloak`.