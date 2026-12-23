locals {
  # nested groups and service principals in a group are left out
  owners = distinct(concat(
    [for id, object in data.azuread_directory_object.owner : id if contains(["User", "ServicePrincipal"], object.type)],
    data.azuread_users.owner_group_member.object_ids,
  ))

  inverted_oauth2_permission_scope_ids = {
    for k, v in data.azuread_service_principal.required_access : k => zipmap(
      values(v.oauth2_permission_scope_ids),
      keys(v.oauth2_permission_scope_ids)
    )
  }
}
