from neo4j import GraphDatabase

uri = "bolt://127.0.0.1:7687"

with GraphDatabase.driver(uri) as driver:
    driver.verify_connectivity()

    with driver.session(database="neo4j") as session:
        print("stations disponibles:")
        result = session.run(
            "MATCH (s:station) RETURN s.name AS name ORDER BY name"
        )
        for record in result:
            print(record["name"])

        station_name = input("==> saisissez le nom d une station: ").strip().lower()
        neighbor_result = session.run(
            """
            MATCH (s:station {name: $station_name})
            OPTIONAL MATCH (s)-[:next_station]-(neighbor:station)
            RETURN s.name AS station, collect(neighbor.name) AS neighbors
            """,
            station_name=station_name,
        ).single()

        if neighbor_result is None:
            print(f"station introuvable: {station_name}")
        else:
            print(f"stations directement relises a {neighbor_result['station']} :")
            for neighbor in neighbor_result["neighbors"]:
                print(f"- {neighbor}")

        start_name = input("==> station de depart: ").strip().lower()
        finish_name = input("==> station d arrivee: ").strip().lower()
        route_result = session.run(
            """
            MATCH path = SHORTEST 1
                (start:station {name: $start_name})-[:next_station]-+
                (finish:station {name: $finish_name})
            RETURN [station IN nodes(path) | station.name] AS stations
            """,
            start_name=start_name,
            finish_name=finish_name,
        ).single()

        if route_result is None:
            print("aucun itineraire trouve")
        else:
            print("Itineraire : " + " -> ".join(route_result["stations"]))