ad_page_contract {
    Multi Factor Authentication page

    @author Claudio Pasolini

}

auth::require_login

set title "[_ mfa.lt_Multi_Factor_Authenti]"

set user_id [auth::require_login]
set session_id [ad_conn session_id] 
set admin_p [acs_user::site_wide_admin_p -user_id $user_id]

set page_title $title
set context {}

if {![db_0or1row get_user_data "select verified_p from mfa_users where user_id = :user_id"]} {
    set verified_p   "f"
    set authorized_p "f"
} else {
    set authorized_p [ad_get_client_property -default "f" mfa authorized_p]
}

set user_status {}
if {$verified_p} {
    if {$authorized_p} {
	append user_status "[_ mfa.lt_You_are_already_a_ver] "
    } else { 
	append user_status "[_ mfa.lt_You_are_a_verified_bu]"
    }
} else {
    append user_status "[_ mfa.lt_You_are_not_a_verifie] "
}

if {[parameter::get_from_package_key -package_key mfa -parameter enforce_2fa]} {
    set mfa_mandatory_p 1
} else {
    set mfa_mandatory_p 0
    if {$verified_p} {
        append user_status "[_ mfa.lt_You_can_opt_out_from_]"
    } else {
        append user_status "[_ mfa.lt_You_can_start_using_i]"
    }
}

set buttons [list [list "[_ mfa.Please_chose_one]" new]]

ad_form -name mfa \
        -mode edit \
        -edit_buttons $buttons \
        -has_edit 1 \
        -form {

    {mfa_p:boolean(radio)
        {options {{"No" f} {"[_ mfa.Yes]" t} }}
        {label "[_ mfa.lt_Do_you_want_to_use_th]"}
	{help_text "[_ mfa.lt_If_you_select_Yes_you]"}
    }

} -on_submit {

    if {$mfa_p} {
	if {$verified_p} {
	    set message "[_ mfa.lt_You_were_already_usin]"
	    set return_url /
	} else {
	    set message "[_ mfa.lt_You_have_chosen_to_us]"
	    set return_url /mfa/setup	    
	}
    } else {
	set return_url /
	if {$verified_p} {
	    set message "[_ mfa.lt_You_were_using_the_MF]"
	    # delete the user row 
	    db_dml delete_user_data "delete from mfa_users where user_id = :user_id"
	} else {
	    set message "[_ mfa.lt_You_were_not_using_th]"
	}
    } 

} -after_submit {

    ad_returnredirect -message "$message" $return_url
    ad_script_abort
}





