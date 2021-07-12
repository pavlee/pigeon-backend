<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=true; section>
    <#if section = "header">
        Promjena lozinke
    <#elseif section = "form">

        <div class="form-wrapper">
            <form class="kc-form-login" action="${url.loginAction}" method="post">
                <fieldset>

                    <input type="text" id="username" name="username" value="${username}" autocomplete="username" readonly="readonly" style="display:none;"/>
                    <input type="password" id="password" name="password" autocomplete="current-password" style="display:none;"/>

                    <div class="form-row">
                        <label for="username">Nova lozinka</label>
                        <input tabindex="1" type="password" id="password-new" name="password-new" autofocus autocomplete="new-password">
                    </div>

                    <div class="form-row">
                        <label for="username">Potvrda lozinke</label>
                        <input tabindex="2" type="password" id="password-confirm" name="password-confirm" autocomplete="new-password">
                    </div>

                    <div class="form-row">
                    <#if isAppInitiatedAction??>
                        <input tabindex="2" class="submit-btn" name="login" id="kc-login" type="submit" value="Submit"/>
                        <input tabindex="3" class="default-btn" type="submit" name="cancel-aia" value="true" />
                    <#else>
                        <input tabindex="2" class="submit-btn" name="login" id="kc-login" type="submit" value="Submit"/>
                    </#if>
                        
                    </div>
                </fieldset>
            </form>
        </div>
    </#if>
</@layout.registrationLayout>
