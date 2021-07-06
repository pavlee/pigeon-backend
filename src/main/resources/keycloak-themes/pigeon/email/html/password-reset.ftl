<#import "template.ftl" as layout>
<@layout.mainLayout active='password' bodyClass='password-reset'; section>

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
        <p>Ovaj link ističe u roku od ${linkExpirationFormatter(linkExpiration)} sati.</p>
        <p>Ukoliko ne želite da promijenite lozinku jednostavno ignorišite ovu poruku i ništa neće biti promijenjeno.</p>
        </td>
    </tr>
</table>

</@layout.mainLayout>