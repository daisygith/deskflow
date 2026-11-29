prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
--   Manifest
--     AUTHENTICATION: Oracle APEX Accounts
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.0'
,p_default_workspace_id=>100001
,p_default_application_id=>100
,p_default_id_offset=>0
,p_default_owner=>'DESK_A_DEV'
);
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(2809396430098253)
,p_name=>'Oracle APEX Accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'procedure ustaw_uzytkownika is',
'begin',
'    select id, rola',
'      into :G_USER_ID, :G_ROLA',
'      from uzytkownicy',
'     where login   = upper(:APP_USER)',
'       and aktywny = ''T'';',
'exception',
'    when no_data_found then',
'        raise_application_error(-20010,',
unistr('            ''Konto '' || :APP_USER || '' nie jest aktywnym u\017Cytkownikiem DeskFlow.'');'),
'end;'))
,p_invalid_session_type=>'LOGIN'
,p_post_auth_process=>'ustaw_uzytkownika'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>49639812
);
wwv_flow_imp.component_end;
end;
/
