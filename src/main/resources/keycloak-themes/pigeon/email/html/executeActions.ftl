<#outputformat "plainText">
<#assign requiredActionsText><#if requiredActions??><#list requiredActions><#items as reqActionItem>${msg("requiredAction.${reqActionItem}")}<#sep>, </#sep></#items></#list></#if></#assign>
</#outputformat>

<#import "template.ftl" as layout>
<@layout.mainLayout active='password-reset' bodyClass='password-reset'; section>

<#if requiredActionsText?contains("Update Password")>
    <table role="presentation" border="0" cellpadding="0" cellspacing="0">
        <tr>
            <td>
                <p>Pozdrav,</p>
                <p>Neko je podnio zahtjev za promjenu lozinke ovog naloga. Ako ste ovo bili Vi, kliknite na dugme ispod da resetujete Vašu lozinku.</p>
                <table role="presentation" border="0" cellpadding="0" cellspacing="0" class="btn btn-primary">
                    <tbody>
                    <tr>
                        <td align="left">
                        <table role="presentation" border="0" cellpadding="0" cellspacing="0">
                            <tbody>
                            <tr>
                                <td><a href="${link}" target="_blank">Resetuj lozinku</a></td>
                            </tr>
                            </tbody>
                        </table>
                        </td>
                    </tr>
                    </tbody>
                </table>
                <p>Ovaj link ističe u roku od ${linkExpirationFormatter(linkExpiration)}.</p>
                <p>Ukoliko ne želite da promijenite lozinku jednostavno ignorišite ovu poruku i ništa neće biti promijenjeno.</p>
            </td>
        </tr>
    </table>
</#if>

<#if requiredActionsText?contains("Verify Email")>
    <table role="presentation" border="0" cellpadding="0" cellspacing="0">
        <tr>
            <td>
                <p>Pozdrav,</p>
                <p>primljena je registracija naloga sa ovom e-mail adresom. Ako ste ovo bili Vi, kliknite na dugme ispod da potvrdite registraciju 
                    i omogućite korišćenje ovog naloga.</p>
                <table role="presentation" border="0" cellpadding="0" cellspacing="0" class="btn btn-primary">
                    <tbody>
                    <tr>
                        <td align="left">
                        <table role="presentation" border="0" cellpadding="0" cellspacing="0">
                            <tbody>
                            <tr>
                                <td><a href="${link}" target="_blank">Potvrdi registraciju</a></td>
                            </tr>
                            </tbody>
                        </table>
                        </td>
                    </tr>
                    </tbody>
                </table>
                <p>Ovaj link ističe u roku od ${linkExpirationFormatter(linkExpiration)}.</p>
                <p>Ukoliko Vi niste inicirali registraciju sa ovom e-mail adresom jednostavno ignorišite ovu poruku.</p>
            </td>
        </tr>
    </table>
</#if>

</@layout.mainLayout>
