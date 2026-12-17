using UnityEngine;

public class ObstacleCleanup : MonoBehaviour
{
    public Transform player;
    public float cleanupDistance = 30f;

    void Update()
    {
        if (player == null)
            return;

        // Delete obstacles far behind the player
        if (transform.position.z <
            player.position.z - cleanupDistance)
        {
            Destroy(gameObject);
        }
    }
}