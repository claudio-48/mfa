<?xml version="1.0"?>
<queryset>

<fullquery name="get_secret">      
      <querytext>
          select secret
	       , verified_p
	  from mfa_users
	  where user_id = :user_id
      </querytext>
</fullquery>

</queryset>
