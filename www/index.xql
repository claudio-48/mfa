<?xml version="1.0"?>
<queryset>

<fullquery name="get_user_data">      
      <querytext>
          select verified_p
	       , authorized_p
	  from mfa_users
	  where user_id = :user_id
      </querytext>
</fullquery>

<fullquery name="delete_user_data">      
      <querytext>
          delete from mfa_users
	  where user_id = :user_id
      </querytext>
</fullquery>
 
</queryset>
