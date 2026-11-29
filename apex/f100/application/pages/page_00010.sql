prompt --application/pages/page_00010
begin
--   Manifest
--     PAGE: 00010
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.0'
,p_default_workspace_id=>100001
,p_default_application_id=>100
,p_default_id_offset=>0
,p_default_owner=>'DESK_A_DEV'
);
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>unistr('Moje zg\0142oszenia')
,p_alias=>unistr('MOJE-ZG\0141OSZENIA')
,p_step_title=>unistr('Moje zg\0142oszenia')
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(2832902851353667)
,p_plug_name=>'Breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2531463326621247859
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_menu_id=>wwv_flow_imp.id(2809638927098253)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4072363345357175094
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(2833655615353671)
,p_plug_name=>unistr('Moje zg\0142oszenia')
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select id,',
'       numer,',
'       tytul,',
'       kategoria,',
'       status,',
'       przypisany,',
'       utworzono,',
'       zaktualizowano,',
'       liczba_komentarzy',
'  from v_zgloszenia',
' where zglaszajacy_id = :G_USER_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_page_header=>unistr('Moje zg\0142oszenia')
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(2833787091353671)
,p_name=>unistr('Moje zg\0142oszenia')
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_owner=>'DEV_ADMIN'
,p_internal_uid=>2833787091353671
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(2834457534353675)
,p_db_column_name=>'ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(2834892635353676)
,p_db_column_name=>'NUMER'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Numer'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(2835261652353676)
,p_db_column_name=>'TYTUL'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Tytul'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(2835649547353678)
,p_db_column_name=>'KATEGORIA'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Kategoria'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(2836031669353678)
,p_db_column_name=>'STATUS'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(2836406035353678)
,p_db_column_name=>'PRZYPISANY'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Przypisany'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(2836801699353678)
,p_db_column_name=>'UTWORZONO'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Utworzono'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(2837282510353678)
,p_db_column_name=>'ZAKTUALIZOWANO'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Zaktualizowano'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(2837602564353678)
,p_db_column_name=>'LICZBA_KOMENTARZY'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Liczba Komentarzy'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(2838085500354121)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'28381'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:NUMER:TYTUL:KATEGORIA:STATUS:PRZYPISANY:UTWORZONO:ZAKTUALIZOWANO:LICZBA_KOMENTARZY'
);
wwv_flow_imp.component_end;
end;
/
