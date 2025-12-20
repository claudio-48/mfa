<?xml version="1.0"?>
<queryset>

<fullquery name="get_username">      
      <querytext>
          select email
	  from parties
	  where party_id = :user_id
      </querytext>
</fullquery>

<fullquery name="insert_mfa_user">      
      <querytext>
          insert into mfa_users (user_id, secret, verified_p, authorized_p)
          values (:user_id, :secret, 'f', 'f')"
      </querytext>
</fullquery>

<fullquery name="check_2fa">      
      <querytext>
          select '1'
	  from mfa_users
	  where user_id = :user_id
      </querytext>
</fullquery>

</queryset>
