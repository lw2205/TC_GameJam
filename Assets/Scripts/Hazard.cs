using UnityEngine;

public class Hazard : MonoBehaviour
{
    public int damage = 10;

    private void OnTriggerEnter(Collider other)
    {
        // Check if the object is the player
        Health health = other.GetComponentInParent<Health>();

        if (health != null)
        {
            // Damage the player
            health.TakeDamage(damage);

            Debug.Log("Player hit hazard! Lost " + damage + " health!");
        }
    }
}