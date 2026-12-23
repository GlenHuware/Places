- dashboard: d07_fisico_online
  title: "7. Fisico e online"
  description: "Il negozio aiuta l'online?"
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  filters:
  - name: "Periodo"
    title: "Periodo"
    type: field_filter
    default_value: "2025/12/01 to 2026/12/01"
    allow_multiple_values: false
    required: false
    model: voltaria_demo
    explore: performance
    field: performance.data_date
    ui_config:
      type: advanced
      display: popover
  elements:
  - name: "t0"
    type: "text"
    title_text: ""
    body_text: "**Il negozio aiuta l'online?** Gli ordini sono rapportati alla dimensione della zona, così si possono confrontare zone grandi e piccole. Vendite, ingressi, target e ordini sono **dati sintetici** di una catena di fantasia. L'effetto vicinanza è stato inserito da noi."
    row: 0
    col: 0
    width: 24
    height: 2
  - name: "Ricavi online"
    title: "Ricavi online"
    model: "voltaria_demo"
    explore: "ordini_online"
    type: "single_value"
    fields: ["ordini_online.ricavi_online"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Periodo": "ordini_online.data_date"}
    row: 2
    col: 0
    width: 6
    height: 3
  - name: "Ordini online"
    title: "Ordini online"
    model: "voltaria_demo"
    explore: "ordini_online"
    type: "single_value"
    fields: ["ordini_online.ordini"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Periodo": "ordini_online.data_date"}
    row: 2
    col: 6
    width: 6
    height: 3
  - name: "Ritiro in negozio"
    title: "Ritiro in negozio"
    model: "voltaria_demo"
    explore: "ordini_online"
    type: "single_value"
    fields: ["ordini_online.quota_ritiro"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Periodo": "ordini_online.data_date"}
    row: 2
    col: 12
    width: 6
    height: 3
  - name: "Crescita sui 12 mesi prima"
    title: "Crescita sui 12 mesi prima"
    model: "voltaria_demo"
    explore: "ordini_online"
    type: "single_value"
    fields: ["ordini_online.crescita_online"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Non segue il filtro Periodo"
    listen: {}
    row: 2
    col: 18
    width: 6
    height: 3
  - name: "Ordini al giorno ogni 1.000 luoghi, per distanza dal negozio"
    title: "Ordini al giorno ogni 1.000 luoghi, per distanza dal negozio"
    model: "voltaria_demo"
    explore: "ordini_online"
    type: "looker_column"
    fields: ["zone_online.fascia_distanza", "ordini_online.ordini_per_1000_luoghi"]
    sorts: ["zone_online.fascia_distanza"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"ordini_online.ordini_per_1000_luoghi": "#257de0"}
    show_value_labels: true
    listen: {"Periodo": "ordini_online.data_date"}
    row: 5
    col: 0
    width: 12
    height: 8
  - name: "Ritiro in negozio, per distanza"
    title: "Ritiro in negozio, per distanza"
    model: "voltaria_demo"
    explore: "ordini_online"
    type: "looker_column"
    fields: ["zone_online.fascia_distanza", "ordini_online.quota_ritiro"]
    sorts: ["zone_online.fascia_distanza"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"ordini_online.quota_ritiro": "#00b894"}
    show_value_labels: true
    listen: {"Periodo": "ordini_online.data_date"}
    row: 5
    col: 12
    width: 12
    height: 8
  - name: "Ricavi online mensili"
    title: "Ricavi online mensili"
    model: "voltaria_demo"
    explore: "ordini_online"
    type: "looker_column"
    fields: ["ordini_online.data_month", "ordini_online.ricavi_online"]
    sorts: ["ordini_online.data_month"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"ordini_online.ricavi_online": "#257de0"}
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Tutti i 24 mesi"
    listen: {}
    row: 13
    col: 0
    width: 12
    height: 8
  - name: "Province dove l'online cresce di più"
    title: "Province dove l'online cresce di più"
    model: "voltaria_demo"
    explore: "ordini_online"
    type: "looker_grid"
    fields: ["zone_online.provincia", "ordini_online.crescita_online", "ordini_online.ordini_ultimi_12m"]
    sorts: ["ordini_online.crescita_online desc"]
    limit: 15
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    series_cell_visualizations: {"ordini_online.crescita_online": {"is_active": true, "palette": {"palette_id": "custom", "custom_colors": ["#cfe2f9", "#257de0"]}}}
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Provincia del negozio più vicino al CAP di consegna"
    listen: {}
    row: 13
    col: 12
    width: 12
    height: 8
