- dashboard: d03_scheda_negozio
  title: "3. Scheda negozio"
  description: "Cosa succede in questo negozio?"
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  filters:
  - name: "Negozio"
    title: "Negozio"
    type: field_filter
    default_value: "Roma Centro 1"
    allow_multiple_values: false
    required: true
    model: voltaria_demo
    explore: negozi
    field: negozi.nome
    ui_config:
      type: dropdown_menu
      display: popover
  elements:
  - name: "t0"
    type: "text"
    title_text: ""
    body_text: "**Cosa succede in questo negozio?** Vendite, ingressi, target e ordini sono **dati sintetici** di una catena di fantasia. Il contesto della zona è reale: Places Insights dal vivo e Overture Maps."
    row: 0
    col: 0
    width: 24
    height: 2
  - name: "Ricavi 12 mesi"
    title: "Ricavi 12 mesi"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["negozi.ricavi_12m"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Negozio": "negozi.nome"}
    row: 2
    col: 0
    width: 4
    height: 3
  - name: "Vendite al mq reali"
    title: "Vendite al mq reali"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["negozi.vendite_mq_reali"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Negozio": "negozi.nome"}
    row: 2
    col: 4
    width: 4
    height: 3
  - name: "Vendite al mq attese"
    title: "Vendite al mq attese"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["negozi.vendite_mq_attese"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Negozio": "negozi.nome"}
    row: 2
    col: 8
    width: 4
    height: 3
  - name: "Scostamento dalle attese"
    title: "Scostamento dalle attese"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["negozi.scostamento_pct"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Negozio": "negozi.nome"}
    row: 2
    col: 12
    width: 4
    height: 3
  - name: "Forza della zona"
    title: "Forza della zona"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["negozi.forza_zona"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Negozio": "negozi.nome"}
    row: 2
    col: 16
    width: 4
    height: 3
  - name: "Indicazione"
    title: "Indicazione"
    model: "voltaria_demo"
    explore: "negozi"
    type: "single_value"
    fields: ["negozi.indicazione"]
    custom_color_enabled: true
    custom_color: "#191919"
    show_single_value_title: true
    show_comparison: false
    listen: {"Negozio": "negozi.nome"}
    row: 2
    col: 20
    width: 4
    height: 3
  - name: "Contesto intorno al negozio (Places Insights)"
    title: "Contesto intorno al negozio (Places Insights)"
    model: "voltaria_demo"
    explore: "contesto_overture"
    type: "looker_grid"
    fields: ["contesto_overture.raggio", "places_contesto.pl_luoghi", "places_contesto.pl_concorrenti", "places_contesto.pl_complementari", "places_contesto.pl_ristoranti", "places_contesto.pl_parcheggi", "places_contesto.pl_rating_medio"]
    sorts: ["contesto_overture.raggio"]
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    listen: {"Negozio": "negozi.nome"}
    row: 5
    col: 0
    width: 14
    height: 6
  - name: "Cosa aiuta e cosa frena la zona"
    title: "Cosa aiuta e cosa frena la zona"
    model: "voltaria_demo"
    explore: "contributi"
    type: "looker_bar"
    fields: ["contributi.fattore", "contributi.contributo"]
    sorts: ["contributi.contributo desc"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"contributi.contributo": "#257de0"}
    show_value_labels: true
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Effetto sulle vendite attese rispetto alla media del formato"
    listen: {"Negozio": "negozi.nome"}
    row: 5
    col: 14
    width: 10
    height: 6
  - name: "Ricavi mensili e previsione a 3 mesi"
    title: "Ricavi mensili e previsione a 3 mesi"
    model: "voltaria_demo"
    explore: "andamento_previsto"
    type: "looker_line"
    fields: ["andamento_previsto.mese_month", "andamento_previsto.tipo", "andamento_previsto.ricavi"]
    pivots: ["andamento_previsto.tipo"]
    sorts: ["andamento_previsto.mese_month", "andamento_previsto.tipo desc"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"Reale - andamento_previsto.ricavi": "#257de0", "Previsto - andamento_previsto.ricavi": "#f47230", "Reale": "#257de0", "Previsto": "#f47230"}
    point_style: "circle"
    show_null_points: false
    note_state: "collapsed"
    note_display: "hover"
    note_text: "AI.FORECAST. Nella prova su settembre-novembre 2026 l'errore medio per negozio è stato del 3-4%"
    listen: {"Negozio": "negozi.nome"}
    row: 11
    col: 0
    width: 14
    height: 8
  - name: "I 5 negozi gemelli"
    title: "I 5 negozi gemelli"
    model: "voltaria_demo"
    explore: "gemelli"
    type: "looker_grid"
    fields: ["gemelli.posizione", "gemello.nome", "gemello.vendite_mq_reali", "gemello.scostamento_pct", "gemello.concorrenti_medi"]
    sorts: ["gemelli.posizione"]
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    note_state: "collapsed"
    note_display: "hover"
    note_text: "Stesso formato, contesto e superficie simili"
    listen: {"Negozio": "negozi.nome"}
    row: 11
    col: 14
    width: 10
    height: 8
  - name: "Giorni fuori norma (settembre - novembre 2026)"
    title: "Giorni fuori norma (settembre - novembre 2026)"
    model: "voltaria_demo"
    explore: "anomalie"
    type: "looker_grid"
    fields: ["anomalie.data_date", "anomalie.tipo", "anomalie.indice", "anomalie.minimo", "anomalie.massimo", "eventi_zona.evento"]
    filters: {"anomalie.anomalia": "yes"}
    sorts: ["anomalie.data_date desc"]
    show_view_names: false
    show_row_numbers: false
    truncate_text: false
    size_to_fit: true
    table_theme: "white"
    limit_displayed_rows: false
    header_font_size: "12"
    rows_font_size: "12"
    enable_conditional_formatting: false
    note_state: "collapsed"
    note_display: "hover"
    note_text: "AI.DETECT_ANOMALIES. 100 = media dei negozi dello stesso formato quel giorno. Provare con Genova Centro, Lecce Parco o Torino Centro 1"
    listen: {"Negozio": "negozi.nome"}
    row: 19
    col: 0
    width: 14
    height: 6
  - name: "Ricavi per categoria, ultimi 12 mesi"
    title: "Ricavi per categoria, ultimi 12 mesi"
    model: "voltaria_demo"
    explore: "performance"
    type: "looker_bar"
    fields: ["categorie.categoria", "performance.ricavi_ultimi_12m"]
    filters: {"categorie.categoria": "-NULL"}
    sorts: ["performance.ricavi_ultimi_12m desc"]
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    x_axis_label: ""
    series_colors: {"performance.ricavi_ultimi_12m": "#257de0"}
    listen: {"Negozio": "negozi.nome"}
    row: 19
    col: 14
    width: 10
    height: 6
