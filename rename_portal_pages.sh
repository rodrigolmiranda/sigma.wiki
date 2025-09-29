#!/bin/bash
# Rename portal-specific pages to PG_ format

# Global Admin pages (22-31)
mv 22_GA_Plans_Catalog.md PG_GA_22_Plans_Catalog.md 2>/dev/null
mv 23_GA_Invoices.md PG_GA_23_Invoices.md 2>/dev/null
mv 24_GA_Usage_Overview.md PG_GA_24_Usage_Overview.md 2>/dev/null
mv 25_GA_Health_Dashboard.md PG_GA_25_Health_Dashboard.md 2>/dev/null
mv 26_GA_Compliance_Overview.md PG_GA_26_Compliance_Overview.md 2>/dev/null
mv 27_GA_Feature_Flags.md PG_GA_27_Feature_Flags.md 2>/dev/null
mv 28_GA_Connectors_Registry.md PG_GA_28_Connectors_Registry.md 2>/dev/null
mv 29_GA_Internal_Users.md PG_GA_29_Internal_Users.md 2>/dev/null
mv 31_GA_Global_Settings.md PG_GA_31_Global_Settings.md 2>/dev/null

# Tenant Workspace pages (32-39, 74-79, 87)
mv 32_TW_Dashboard.md PG_TW_32_Dashboard.md 2>/dev/null
mv 33_TW_Poll_Analytics.md PG_TW_33_Poll_Analytics.md 2>/dev/null
mv 34_TW_Connectors.md PG_TW_34_Connectors.md 2>/dev/null
mv 35_TW_Ask.md PG_TW_35_Ask.md 2>/dev/null
mv 36_TW_Ask_Sources.md PG_TW_36_Ask_Sources.md 2>/dev/null
mv 37_TW_Broadcast_Composer.md PG_TW_37_Broadcast_Composer.md 2>/dev/null
mv 38_TW_Broadcast_History.md PG_TW_38_Broadcast_History.md 2>/dev/null
mv 39_TW_Engagement_Analytics.md PG_TW_39_Engagement_Analytics.md 2>/dev/null
mv 74_TW_Safety_Analytics.md PG_TW_74_Safety_Analytics.md 2>/dev/null
mv 75_TW_Custom_Reports.md PG_TW_75_Custom_Reports.md 2>/dev/null
mv 76_TW_Users.md PG_TW_76_Users.md 2>/dev/null
mv 77_TW_Billing.md PG_TW_77_Billing.md 2>/dev/null
mv 78_TW_Settings.md PG_TW_78_Settings.md 2>/dev/null
mv 79_TW_Audit_Logs.md PG_TW_79_Audit_Logs.md 2>/dev/null
mv 87_TW_Data_Exports.md PG_TW_87_Data_Exports.md 2>/dev/null

echo "Portal pages renamed to PG_ format"