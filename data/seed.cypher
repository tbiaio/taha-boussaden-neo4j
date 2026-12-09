// Create uniqueness rules for the graph's names.
CREATE CONSTRAINT station_name_unique IF NOT EXISTS
FOR (s:station) REQUIRE s.name IS UNIQUE;

CREATE CONSTRAINT line_name_unique IF NOT EXISTS
FOR (l:line) REQUIRE l.name IS UNIQUE;

// Create the three transit lines.
UNWIND ["red", "green", "blue"] AS line_name
MERGE (:line {name: line_name});

// Create the station nodes.
UNWIND [
  "casablanca", "rabat", "fes", "agadir", "meknes", "oujda", "kenitra",
  "tetouan", "safi", "el jadida", "laayoune", "mirleft", "tantan"
] AS station_name
MERGE (:station {name: station_name});

// Record which stations each line serves.
UNWIND ["casablanca", "rabat", "kenitra", "tetouan"] AS station_name
MATCH (s:station {name: station_name})
MATCH (l:line {name: "red"})
MERGE (s)-[:belongs_to]->(l);

UNWIND ["casablanca", "rabat", "safi", "agadir"] AS station_name
MATCH (s:station {name: station_name})
MATCH (l:line {name: "green"})
MERGE (s)-[:belongs_to]->(l);

UNWIND [
  "agadir", "mirleft", "tantan", "laayoune", "oujda", "meknes", "fes", "el jadida"
] AS station_name
MATCH (s:station {name: station_name})
MATCH (l:line {name: "blue"})
MERGE (s)-[:belongs_to]->(l);

// Store each adjacent station pair once, in the chosen route order.
MATCH (a:station {name: "casablanca"}),
      (b:station {name: "rabat"}),
      (c:station {name: "kenitra"}),
      (d:station {name: "tetouan"})
MERGE (a)-[:next_station]->(b)
MERGE (b)-[:next_station]->(c)
MERGE (c)-[:next_station]->(d);

MATCH (a:station {name: "casablanca"}),
      (b:station {name: "rabat"}),
      (c:station {name: "safi"}),
      (d:station {name: "agadir"})
MERGE (a)-[:next_station]->(b)
MERGE (b)-[:next_station]->(c)
MERGE (c)-[:next_station]->(d);

MATCH (a:station {name: "agadir"}),
      (b:station {name: "mirleft"}),
      (c:station {name: "tantan"}),
      (d:station {name: "laayoune"}),
      (e:station {name: "oujda"}),
      (f:station {name: "meknes"}),
      (g:station {name: "fes"}),
      (h:station {name: "el jadida"})
MERGE (a)-[:next_station]->(b)
MERGE (b)-[:next_station]->(c)
MERGE (c)-[:next_station]->(d)
MERGE (d)-[:next_station]->(e)
MERGE (e)-[:next_station]->(f)
MERGE (f)-[:next_station]->(g)
MERGE (g)-[:next_station]->(h);
