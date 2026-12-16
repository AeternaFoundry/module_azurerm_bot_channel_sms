variable "bot_channel_sms" {
  description = <<EOT
Map of bot_channel_sms, attributes below
Required:
    - bot_name
    - location
    - phone_number
    - resource_group_name
    - sms_channel_account_security_id
    - sms_channel_auth_token (or both of the two fields below)
    - sms_channel_auth_token_key_vault_id (with sms_channel_auth_token_key_vault_secret_name, reads sms_channel_auth_token from Key Vault instead)
    - sms_channel_auth_token_key_vault_secret_name (with sms_channel_auth_token_key_vault_id, reads sms_channel_auth_token from Key Vault instead)
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    bot_name                                     = string
    location                                     = string
    phone_number                                 = string
    resource_group_name                          = string
    sms_channel_account_security_id              = string
    sms_channel_auth_token                       = optional(string)
    sms_channel_auth_token_key_vault_id          = optional(string)
    sms_channel_auth_token_key_vault_secret_name = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_sms : (
        v.sms_channel_auth_token != null || (v.sms_channel_auth_token_key_vault_id != null && v.sms_channel_auth_token_key_vault_secret_name != null)
      )
    ])
    error_message = "must set sms_channel_auth_token, or both sms_channel_auth_token_key_vault_id and sms_channel_auth_token_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_sms : (
        (v.sms_channel_auth_token_key_vault_id == null) == (v.sms_channel_auth_token_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both sms_channel_auth_token_key_vault_id and sms_channel_auth_token_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_sms : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_sms : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_sms : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_sms : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_sms : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_sms : (
        (length(v.bot_name) >= 4 && length(v.bot_name) <= 42) && (can(regex("^[a-zA-Z0-9][a-zA-Z0-9_-]*$", v.bot_name)))
      )
    ])
    error_message = "all of: must be between 4 and 42 characters; must start with a letter or digit and may only contain alphanumeric characters, underscores and dashes"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_sms : (
        length(v.phone_number) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_sms : (
        length(v.sms_channel_account_security_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_channel_sms : (
        v.sms_channel_auth_token == null || (length(v.sms_channel_auth_token) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

