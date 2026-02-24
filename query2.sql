-- Query 2
SELECT
  al.Title  AS AlbumTitle,
  ar.Name   AS ArtistName
FROM albums  AS al
JOIN artists AS ar
  ON ar.ArtistId = al.ArtistId
WHERE al.Title IS NOT NULL
  AND ar.Name  IS NOT NULL
ORDER BY al.Title, ar.Name;
