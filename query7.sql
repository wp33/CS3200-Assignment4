-- Query 7
SELECT
  COUNT(*) AS ArtistsWithAtLeast10MPEGTracks
FROM (
  SELECT
    ar.ArtistId
  FROM artists AS ar
  JOIN albums  AS al ON al.ArtistId = ar.ArtistId
  JOIN tracks  AS t  ON t.AlbumId   = al.AlbumId
  JOIN media_types AS mt ON mt.MediaTypeId = t.MediaTypeId
  WHERE mt.Name IS NOT NULL
    AND LOWER(mt.Name) LIKE '%mpeg%'
  GROUP BY ar.ArtistId
  HAVING COUNT(t.TrackId) >= 10
) AS x;
