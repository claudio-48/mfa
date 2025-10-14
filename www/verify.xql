<?xml version="1.0"?>
<queryset>

<fullquery name="get_secret">      
      <querytext>
          select secret
	  from mfa_users
	  where user_id = :user_id
      </querytext>
</fullquery>

<fullquery name="mark_as_authorized">      
      <querytext>
          update mfa_users set
	      verified_p   = 't'
	    , authorized_p = 't'
          where user_id = :user_id
      </querytext>
</fullquery>

<fullquery name="mark_as_not_authorized">      
      <querytext>
          update mfa_users set
	      authorized_p = 'f'
          where user_id = :user_id
      </querytext>
</fullquery>

</queryset>
