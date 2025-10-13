ad_page_contract {
    Toggle the content of the parameter enforce_2fa_p

    @author Claudio Pasolini

}

if {[acs_user::site_wide_admin_p -user_id [ad_conn user_id]]} {
    if {[parameter::get_from_package_key -package_key mfa -parameter enforce_2fa]} {
	parameter::set_from_package_key -package_key mfa -parameter enforce_2fa -value "0"
    } else {
	parameter::set_from_package_key -package_key mfa -parameter enforce_2fa -value "1"
    }
    set message "[_ mfa.lt_The_parameter_has_bee]"
} else {
    set message "[_ mfa.lt_Sorry_you_have_to_be_]"
}

ad_returnredirect -message "$message" /mfa/
ad_script_abort 
