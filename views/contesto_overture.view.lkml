view: contesto_overture {
  label: "Contesto Overture"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.ctx_overture` ;;

  dimension: chiave {
    primary_key: yes
    hidden: yes
    type: string
    label: "Chiave"
    description: "Chiave tecnica"
    sql: CONCAT(${TABLE}.id_negozio,'|',CAST(${TABLE}.raggio_m AS STRING)) ;;
  }

  dimension: id_negozio {
    hidden: yes
    type: string
    label: "Codice negozio"
    description: "Codice del negozio, per esempio NEG035"
    sql: ${TABLE}.id_negozio ;;
  }

  dimension: raggio_m {
    type: number
    label: "Raggio (metri)"
    description: "Distanza dal negozio: 500, 1000 o 3000 metri"
    sql: ${TABLE}.raggio_m ;;
    value_format: "#,##0"
  }

  dimension: raggio {
    type: string
    label: "Raggio"
    description: "500 m, 1 km o 3 km"
    sql: CASE ${TABLE}.raggio_m WHEN 500 THEN '500 m' WHEN 1000 THEN '1 km' ELSE '3 km' END ;;
    order_by_field: raggio_m
  }

  measure: ov_concorrenti {
    type: average
    label: "Concorrenti (Overture)"
    description: "Concorrenti nel raggio scelto, media per negozio. Fonte Overture Maps"
    sql: ${TABLE}.concorrenti ;;
    value_format: "#,##0.0"
  }

  measure: ov_complementari {
    type: average
    label: "Complementari (Overture)"
    description: "Complementari nel raggio scelto, media per negozio. Fonte Overture Maps"
    sql: ${TABLE}.complementari ;;
    value_format: "#,##0.0"
  }

  measure: ov_ristorazione {
    type: average
    label: "Ristoranti e bar (Overture)"
    description: "Ristoranti e bar nel raggio scelto, media per negozio. Fonte Overture Maps"
    sql: ${TABLE}.ristorazione ;;
    value_format: "#,##0.0"
  }

  measure: ov_luoghi {
    type: average
    label: "Tutti i luoghi (Overture)"
    description: "Tutti i luoghi nel raggio scelto, media per negozio. Fonte Overture Maps"
    sql: ${TABLE}.luoghi_totali ;;
    value_format: "#,##0.0"
  }
}
