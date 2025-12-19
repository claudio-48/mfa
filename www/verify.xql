<?xml version="1.0"?>
<queryset>

<fullquery name="get_secret">      
      <querytext>
          select secret
	  from mfa_users
	  where user_id = :user_id
      </querytext>
</fullquery>

<fullquery name="mark_as_verified">      
      <querytext>
          update mfa_users set
	      verified_p   = 't'
          where user_id = :user_id
      </querytext>
</fullquery>

</queryset>
