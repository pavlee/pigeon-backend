<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=true; section>
    <#if section = "header">
        ${msg("emailForgotTitle")}
    <#elseif section = "form">

        <div class="form-wrapper">
            <form class="kc-form-login" action="${url.loginAction}" method="post">
                <fieldset>
                    <div class="form-row">
                        <label for="username" class="${properties.kcLabelClass!}">Email</label>
                        <#if auth?has_content && auth.showUsername()>
                            <input tabindex="1" id="username" name="username" type="text" required autofocus value="${auth.attemptedUsername}">
                        <#else>
                            <input tabindex="1" id="username" name="username" type="text" required autofocus>
                        </#if>
                    </div>

                    <div class="form-row">
                        <a style="font-size: 14px" tabindex="3" href="${url.loginUrl}">Nazad na prijavu</a>
                    </div>

                    <div class="form-row">
                        <input tabindex="2" class="submit-btn" name="login" id="kc-login" type="submit" value="Submit"/>
                    </div>
                </fieldset>
            </form>
        </div>
    <#elseif section = "info" >
        Ukucajte Vaše korisničko ime/email adresu i mi ćemo Vam poslati instrukcije za kreiranje nove lozinke.
    </#if>
</@layout.registrationLayout>
