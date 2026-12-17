using UnityEngine;
using UnityEngine.UI;

public class BlueDamageEffect : MonoBehaviour
{
    public Health playerHealth;
    public Image blueOverlay;

    [Range(0f, 1f)]
    public float maxBlueIntensity = 0.7f;

    public float transitionSpeed = 3f;

    void Start()
    {
        if (blueOverlay != null)
        {
            blueOverlay.color = new Color(0f, 225f, 225f, 0f);
        }
    }

    void Update()
    {
        if (playerHealth == null || blueOverlay == null)
        {
            return;
        }

        if (playerHealth.maxHealth <= 0)
        {
            return;
        }

        // Calculate remaining health
        float healthPercentage =
            (float)playerHealth.currentHealth /
            playerHealth.maxHealth;

        // Calculate how blue the screen should be
        float targetIntensity =
            (1f - Mathf.Clamp01(healthPercentage))
            * maxBlueIntensity;

        // Smoothly transition to the target colour
        Color currentColor = blueOverlay.color;

        float newAlpha = Mathf.MoveTowards(
            currentColor.a,
            targetIntensity,
            transitionSpeed * Time.deltaTime
        );

        blueOverlay.color = new Color(
            0f,
            225f,
            225f,
            newAlpha
        );
    }
}
