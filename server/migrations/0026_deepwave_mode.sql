-- Deep Wave per tablet (owner, 1.1.681): 0 = not shown, 1 = in the menu, 2 = the only thing (the studio's tablet:
-- the app opens straight into Deep Wave, every other part hidden). Set in the admin's Таблети, sent with refresh.
ALTER TABLE activations ADD COLUMN deepwave INTEGER NOT NULL DEFAULT 0;
