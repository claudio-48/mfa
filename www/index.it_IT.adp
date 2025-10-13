<master>
<property name="doc(title)">Autenticazione a due fattori (MFA)</property>
<property name="context">@context;literal@</property>

<if @mfa_mandatory_p@ true>
  <h2>L'Autenticazione a due fattori è obbligatoria</h2>
  <p>@user_status;literal@</p>
</if>
<else>
  <h2>L'Autenticazione a due fattori è opzionale</h2>
    <p>@user_status;literal@</p>
  <formtemplate id="mfa"></formtemplate>
</else>

<p>Nel contesto di questo package <i>verificato</i> significa che hai già superato con successo il setup iniziale con il QRcode, condividendo con Google Authenticator (o altre app conformi al RFC 6238) una chiave segreta criptata. <i>Autorizzato</i> significa che hai superato la verifica digitando una One Time Password (OTP) valida.</p>

<if @admin_p@ true>
    <p>Come amministratore del sito puoi <a href="toggle">commutare</a> il parametro che definisce la MFA come obbligatoria per tutti oppure selezionabile dal singolo utente.</p>
</if>
 
