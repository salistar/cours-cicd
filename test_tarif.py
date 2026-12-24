from tarif import frais_livraison

def test_commande_a_50():
    assert frais_livraison(50) == 0

def test_commande_a_49():
    assert frais_livraison(49) == 5
