<?php
// BFM Économie Article API – PHP example (ext-curl)
// Usage: PILOTERR_API_KEY=your-key php article.php

$params = http_build_query([
    'query' => 'https://www.bfmtv.com/economie/economie-social/david-lisnard-voudrait-il-privatiser-la-secu-il-faut-fouiller-dans-son-site-de-campagne-pour-decouvrir-ce-qu-il-veut-faire-s-inspirer-du-modele-neerlandais_AV-202612040106.html',
]);

$ch = curl_init('https://api.piloterr.com/v2/bfmtv/article?' . $params);
curl_setopt_array($ch, [
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_TIMEOUT => 120,
    CURLOPT_HTTPHEADER => ['x-api-key: ' . getenv('PILOTERR_API_KEY')],
]);

$body = curl_exec($ch);
$status = curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);

if ($status !== 200) {
    fwrite(STDERR, "Piloterr error $status: $body\n");
    exit(1);
}

$data = json_decode($body, true);
echo json_encode($data, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE), PHP_EOL;
