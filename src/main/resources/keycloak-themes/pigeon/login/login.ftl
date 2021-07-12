<#import "template.ftl" as layout>

<@layout.registrationLayout displayInfo=social.displayInfo displayWide=(realm.password && social.providers??); section>
    <#if section = "header">
        ${msg("doLogIn")}
    <#elseif section = "form">

        <#if realm.password>
            <div class="form-wrapper">
                <form class="kc-form-login" onsubmit="login.disabled = true; return true;" action="${url.loginAction}" method="post">
                    <fieldset>
                        <div class="form-row">
                            <label for="username" class="${properties.kcLabelClass!}">
                                <#if !realm.loginWithEmailAllowed>${msg("username")}<#elseif !realm.registrationEmailAsUsername>${msg("usernameOrEmail")}<#else>${msg("email")}</#if>
                            </label>
                            <input tabindex="1" id="username" name="username" type="text" required placeholder="Username">
                        </div>

                        <div class="form-row">
                            <label for="password" class="${properties.kcLabelClass!}">${msg("password")}</label>
                            <input tabindex="2" id="password" name="password" type="password" autocomplete="off" required>
                        </div>

                        <#if realm.resetPasswordAllowed>
                            <div class="form-row">
                                <a tabindex="4" href="${url.loginResetCredentialsUrl}">Zaboravili ste lozinku?</a>
                            </div>
                        </#if>

                        <input type="hidden" id="id-hidden-input" name="credentialId" <#if auth.selectedCredential?has_content>value="${auth.selectedCredential}"</#if>/>
                        <div class="form-row">
                            <input tabindex="3" class="submit-btn" name="login" id="kc-login" type="submit" value="Login"/>
                        </div>
                    </fieldset>
                </form>
            </div>
        </#if>
        
      </div>
    </#if>

</@layout.registrationLayout>
