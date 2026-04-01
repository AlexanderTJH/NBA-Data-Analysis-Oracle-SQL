import pandas as pd
import numpy as np

df = pd.read_csv('ER_Game.csv')

# Fetch 4000 rows with random seasons
df_sampled = df.sample(n=5000, replace=True)
df_sampled['season'] = np.random.randint(2000, 2023, size=len(df_sampled))

df_sampled.to_csv('ER_small_Games.csv', index=False)