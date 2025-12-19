ad_page_contract {
    Verify the OTP code
} {
    code:notnull
}

set user_id [ad_conn user_id]
set session_id [ad_conn session_id]

set secret [db_string get_secret {select secret from mfa_users where user_id = :user_id} -default ""]

# the qrcode file is no more needed
file delete "[acs_root_dir]/packages/mfa/www/tmp/mfa_qr_${user_id}.png"

if {[mfa::verify -secret $secret -code $code]} {

    # mark the user as verified
    db_dml mark_as_verified {
        update mfa_users set
	  verified_p   = 't'
        where user_id = :user_id
    }

    # mark the user as authorized for the current session
    ad_set_client_property mfa authorized_p t

    ad_returnredirect "/"
    
} else {

    # mark the user as NOT authorized for the current session
    ad_set_client_property $session_id mfa authorized_p f    

    set errmsg {<p class="text-bg-danger">The Code is not valid, retry.</p>}
    ad_returnredirect -html -message $errmsg /mfa/setup
}
