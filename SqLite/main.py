import os
import sqlite3
from pymongo import MongoClient

from affichage import Affichage
from game_classes import Game, Player, Vague
from vues import OPTIONS_ECRAN_TITRE, VueEcranTitre


def main():
    #client  MongoClient(os.getenv("MONGO_URL"))
    #db = client["game_db"]
    conn = sqlite3.connect('db.db')
    cursor = conn.cursor()
    game = Game(Player("Joueur", 0, [], []), cursor, Vague(1, [], cursor))

    


#Connect to the SQLite database (or create it if it doesn't exist)
    







    try:
        while True:
            choix = Affichage.display_vue(
                VueEcranTitre(), len(OPTIONS_ECRAN_TITRE))
            quitter = False
            if choix == 0:
                quitter = game.LaunchGame()
            elif choix == 1:
                quitter = game.LoadGame()
            elif choix == 2:
                game.ShowLeaderboard()
            elif choix == 3 or choix is None:
                quitter = True
            if quitter:
                game.Exit()
    finally:
        conn.close()


if __name__ == "__main__":
    main()
    
