-- Table privileges are required in addition to RLS policies. Restore only
-- the operations already represented by policies for authenticated users.
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
  account_invitations,
  ai_configs,
  ai_knowledge_chunks,
  ai_knowledge_documents,
  api_keys,
  automation_steps,
  automations,
  broadcast_recipients,
  broadcasts,
  contact_custom_values,
  contact_notes,
  contact_tags,
  contacts,
  conversations,
  custom_fields,
  deals,
  flow_nodes,
  flows,
  message_reactions,
  message_templates,
  messages,
  pipelines,
  quick_replies,
  tags,
  webhook_endpoints,
  whatsapp_config
TO authenticated;

GRANT SELECT, UPDATE ON TABLE accounts, profiles TO authenticated;

GRANT SELECT ON TABLE
  ai_usage_log,
  automation_logs,
  flow_run_events,
  flow_runs,
  member_presence
TO authenticated;

-- Keep notification updates restricted to their read marker.
GRANT SELECT ON TABLE notifications TO authenticated;
REVOKE UPDATE ON TABLE notifications FROM authenticated;
GRANT UPDATE (read_at) ON TABLE notifications TO authenticated;
