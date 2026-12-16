variable "stream_analytics_stream_input_eventhub_v2s" {
  description = <<EOT
Map of stream_analytics_stream_input_eventhub_v2s, attributes below
Required:
    - eventhub_name
    - name
    - servicebus_namespace
    - stream_analytics_job_id
    - serialization (block):
        - encoding (optional)
        - field_delimiter (optional)
        - type (required)
Optional:
    - authentication_mode
    - eventhub_consumer_group_name
    - partition_key
    - shared_access_policy_key
    - shared_access_policy_key_key_vault_id (with shared_access_policy_key_key_vault_secret_name, reads shared_access_policy_key from Key Vault instead)
    - shared_access_policy_key_key_vault_secret_name (with shared_access_policy_key_key_vault_id, reads shared_access_policy_key from Key Vault instead)
    - shared_access_policy_name
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    eventhub_name                                  = string
    name                                           = string
    servicebus_namespace                           = string
    stream_analytics_job_id                        = string
    authentication_mode                            = optional(string)
    eventhub_consumer_group_name                   = optional(string)
    partition_key                                  = optional(string)
    shared_access_policy_key                       = optional(string)
    shared_access_policy_key_key_vault_id          = optional(string)
    shared_access_policy_key_key_vault_secret_name = optional(string)
    shared_access_policy_name                      = optional(string)
    serialization = object({
      encoding        = optional(string)
      field_delimiter = optional(string)
      type            = string
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        (v.shared_access_policy_key_key_vault_id == null) == (v.shared_access_policy_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both shared_access_policy_key_key_vault_id and shared_access_policy_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        can(regex("^(/[^/]+/[^/]+)+$", v.stream_analytics_job_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        length(v.servicebus_namespace) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        length(v.eventhub_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        v.eventhub_consumer_group_name == null || (length(v.eventhub_consumer_group_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        v.shared_access_policy_key == null || (length(v.shared_access_policy_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        v.shared_access_policy_name == null || (length(v.shared_access_policy_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        v.partition_key == null || (length(v.partition_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        v.authentication_mode == null || (contains(["Msi", "ConnectionString"], v.authentication_mode))
      )
    ])
    error_message = "must be one of: \"Msi\", \"ConnectionString\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        contains(["Avro", "Csv", "Json"], v.serialization.type)
      )
    ])
    error_message = "must be one of: \"Avro\", \"Csv\", \"Json\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        v.serialization.field_delimiter == null || (contains([" ", ",", "\t", "|", ";"], v.serialization.field_delimiter))
      )
    ])
    error_message = "must be one of: \" \", \",\", \"\\t\", \"|\", \";\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_stream_input_eventhub_v2s : (
        v.serialization.encoding == null || (contains(["UTF8"], v.serialization.encoding))
      )
    ])
    error_message = "must be one of: \"UTF8\""
  }
}

