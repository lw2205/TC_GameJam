using UnityEngine;

public class Hazard : MonoBehaviour
{
    public int damage = 10;

    public GameObject brokenObject;

    public float explosionForce = 300f;
    public float explosionRadius = 3f;
    public float destroyDelay = 3f;

    private bool hasBroken = false;

    private void OnTriggerEnter(Collider other)
    {
        if (hasBroken) return;

        Health health = other.GetComponentInParent<Health>();

        if (health == null) return;

        hasBroken = true;

        // Damage the player
        health.TakeDamage(damage);

        // Spawn broken object
        if (brokenObject != null)
        {
            GameObject pieces = Instantiate(
                brokenObject,
                transform.position,
                transform.rotation
            );

            // Make pieces fly apart
            Rigidbody[] rigidbodies =
                pieces.GetComponentsInChildren<Rigidbody>();

            foreach (Rigidbody rb in rigidbodies)
            {
                rb.AddExplosionForce(
                    explosionForce,
                    transform.position,
                    explosionRadius
                );
            }

            // Remove pieces after a few seconds
            Destroy(pieces, destroyDelay);
        }

        // Destroy original object
        Destroy(gameObject);
    }
}