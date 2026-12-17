using UnityEngine;

public class HealWarmth: MonoBehaviour
{
    [Header("Healing Settings")]
    public int healAmount = 30;

    private void OnTriggerEnter(Collider other)
    {
        // Find the player's Health script
        Health health = other.GetComponentInParent<Health>();

        if (health != null)
        {
            // Only heal if the player is injured
            if (health.currentHealth < health.maxHealth)
            {
                // Heal the player
                health.Heal(healAmount);

                Debug.Log("Player healed by " + healAmount);

                // Remove the healing pickup
                Destroy(gameObject);
            }
        }
    }
}
