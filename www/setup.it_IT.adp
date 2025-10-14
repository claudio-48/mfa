<master>
<property name="doc(title)">Autenticazione a due fattori (MFA) Setup</property>
<property name="context">@context;literal@</property>
<property name="focus">otp.code</property></if>    

<h2>Autenticazione a due fattori - Setup</h2>

<if @qrcode_p;noquote@ true and @verified_p@ false>
  <p>Inquadra il QR code con Google Authenticator, Authy o altre app conformi:</p>
  <img src="/mfa/tmp/mfa_qr_@user_id;noquote@.png" alt="QR code" width="200" heigth="200" />
</if>

<div>
<form method="post" action="/mfa/verify">
  Inserisci il codice generato dalla app: <input type="text" name="code"/>
  <input type="submit" value="Verifica"/>
</form>
</div>
<div>
  <p>Se non riesci a digitare un codice valido, ad esempio perché hai perso il tuo smartphone, puoi tornare
    alla seguente <a href="/mfa/">pagina</a> e sceglier 'No'.</p>
</div>
