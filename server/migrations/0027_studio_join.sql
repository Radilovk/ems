-- A studio's own licence made by its code (owner, 1.1.68x): the studio's id on XB-Studio typed in Достъп и лиценз
-- (e.g. "ergoline") makes it the first time and puts the tablet on it — no admin panel. Only such a licence is ever
-- joined by its code; one made in the admin panel (Burgas "xbody") never is.
ALTER TABLE licenses ADD COLUMN studio_join INTEGER NOT NULL DEFAULT 0;
