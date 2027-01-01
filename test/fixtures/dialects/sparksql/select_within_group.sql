SELECT percentile_cont(0.25) WITHIN GROUP (ORDER BY v) FROM aggr;

SELECT
    k,
    percentile_cont(0.25) WITHIN GROUP (ORDER BY v) AS p25,
    percentile_disc(0.25) WITHIN GROUP (ORDER BY v DESC) AS p75
FROM aggr
GROUP BY k
ORDER BY k;

SELECT mode() WITHIN GROUP (ORDER BY v) FROM aggr;

SELECT listagg(DISTINCT v, ', ') WITHIN GROUP (ORDER BY v) FROM aggr;

-- WITHIN GROUP together with FILTER
SELECT
    percentile_cont(0.5) WITHIN GROUP (ORDER BY v) FILTER (WHERE k > 0) AS median
FROM aggr;

-- WITHIN GROUP as a window function
SELECT
    k,
    percentile_cont(0.5) WITHIN GROUP (ORDER BY v) OVER (PARTITION BY k) AS median
FROM aggr;

-- FILTER together with OVER
SELECT sum(v) FILTER (WHERE v > 0) OVER (PARTITION BY k) FROM aggr;
