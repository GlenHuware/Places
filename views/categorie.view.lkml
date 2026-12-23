view: categorie {
  label: "Categoria"
  sql_table_name: `hw-bi-glen-sandbox.demo_retail.dim_categorie` ;;

  dimension: id_categoria {
    primary_key: yes
    hidden: yes
    type: string
    label: "Codice categoria"
    description: "Codice della categoria"
    sql: ${TABLE}.id_categoria ;;
  }

  dimension: categoria {
    type: string
    label: "Categoria"
    description: "Categoria di prodotto: telefonia, informatica, TV e audio, elettrodomestici, gaming, accessori, servizi. Sinonimi: reparto, famiglia"
    sql: ${TABLE}.categoria ;;
  }
}
