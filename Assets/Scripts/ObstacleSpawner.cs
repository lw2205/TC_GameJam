using UnityEngine;

public class ObstacleSpawner : MonoBehaviour
{
    [Header("Player")]
    public Transform player;

    [Header("Obstacles")]
    public GameObject[] obstaclePrefabs;

    [Header("Spawn Settings")]
    public float spawnDistance = 60f;
    public float minSpawnGap = 10f;
    public float maxSpawnGap = 20f;
    public float pathWidth = 4f;
    public float obstacleHeight = 0f;

    [Header("Cleanup")]
    public float cleanupDistance = 30f;

    private float nextSpawnZ;

    void Start()
    {
        if (player != null)
        {
            nextSpawnZ = player.position.z + 20f;
        }
    }

    void Update()
    {
        if (player == null || obstaclePrefabs.Length == 0)
            return;

        // Spawn obstacles ahead of the player
        while (nextSpawnZ < player.position.z + spawnDistance)
        {
            SpawnObstacle();

            nextSpawnZ += Random.Range(
                minSpawnGap,
                maxSpawnGap
            );
        }
    }

    void SpawnObstacle()
    {
        // Choose a random obstacle
        int randomIndex = Random.Range(
            0,
            obstaclePrefabs.Length
        );

        GameObject obstacle = obstaclePrefabs[randomIndex];

        if (obstacle == null)
            return;

        // Choose random position across the road
        float randomX = Random.Range(
            -pathWidth,
            pathWidth
        );

        Vector3 spawnPosition = new Vector3(
            randomX,
            obstacleHeight,
            nextSpawnZ
        );

        // Spawn obstacle
        GameObject spawnedObstacle = Instantiate(
            obstacle,
            spawnPosition,
            obstacle.transform.rotation
        );

        // Add cleanup component
        ObstacleCleanup cleanup =
            spawnedObstacle.GetComponent<ObstacleCleanup>();

        if (cleanup == null)
        {
            cleanup = spawnedObstacle.AddComponent<ObstacleCleanup>();
        }

        cleanup.player = player;
        cleanup.cleanupDistance = cleanupDistance;
    }

    void OnValidate()
    {
        minSpawnGap = Mathf.Max(1f, minSpawnGap);
        maxSpawnGap = Mathf.Max(minSpawnGap, maxSpawnGap);
        spawnDistance = Mathf.Max(1f, spawnDistance);
        pathWidth = Mathf.Max(0f, pathWidth);
        cleanupDistance = Mathf.Max(0f, cleanupDistance);
    }
}



