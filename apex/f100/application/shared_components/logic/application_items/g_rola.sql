prompt --application/shared_components/logic/application_items/g_rola
begin
--   Manifest
--     APPLICATION ITEM: G_ROLA
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.0'
,p_default_workspace_id=>100001
,p_default_application_id=>100
,p_default_id_offset=>0
,p_default_owner=>'DESK_A_DEV'
);
wwv_flow_imp_shared.create_flow_item(
 p_id=>wwv_flow_imp.id(2825559278115560)
,p_name=>'G_ROLA'
,p_protection_level=>'I'
,p_version_scn=>49638353
);
wwv_flow_imp.component_end;
end;
/
