# Your shift ends at 14:15. What goes in the ticket?

The last note on **SD-17** reads like this.

> Riley got the alert. Follow up.

You have five minutes left on shift. At 14:15 the incoming identity analyst takes over. The next ticket update is due by 14:30. All times are UTC and the case is fictional.

| UTC | Source | Evidence |
|---|---|---|
| 14:03–14:05 | Portal | Three failed sign-ins for `lab.riley` from `192.0.2.60`. |
| 14:06 | Portal | A sign-in succeeds for the same account and IP address. |
| 14:07 | Notification log | Sign-in notice queued. Delivery status unknown. |
| 14:10 | Service desk | A caller says, “I’m Riley. I got a sign-in notification at lunch.” The directory callback is pending. |

**Replace the note in one sentence.** Who should do what next, and which timestamped fact explains why?

> By 14:30 UTC, [owner] should [action] because at [time] UTC, [fact].

[Share your sentence in the reply thread](https://github.com/JijoShibu/soc-auth-investigation/issues/6) before opening the example.

<details>
<summary>Compare your sentence with a worked example</summary>

> By 14:30 UTC, the incoming analyst should call Riley on the directory number to verify the 14:06 sign-in because the 14:10 caller’s identity is still unconfirmed.

The portal recorded a successful sign-in. The notification log shows only that a notice entered the queue. Even a verified delivery would leave one question open. Who signed in?

If the call goes unanswered, record the attempt by 14:30, keep SD-17 open and assign the next check. If the verified account owner denies the sign-in, escalate immediately under the incident process.

</details>

## Optional practice · Write the full five-line handoff

Give the incoming analyst enough detail to act without calling you back.

1. **Situation** — What does the next analyst need to decide?
2. **Evidence** — Which records and times support that decision?
3. **Unknowns** — Which claim or fact still needs checking?
4. **Owner and action** — Who does what next, using which source?
5. **Follow-up** — When is the next update, and what changes the response?

<details>
<summary>Compare your five lines with a complete ticket update</summary>

1. **Situation** — SD-17 concerns a successful lab.riley sign-in at 14:06 UTC that may be unfamiliar to the account owner.
2. **Evidence** — Three failures from 192.0.2.60 preceded the success. The portal queued a notice at 14:07 and the desk received a call at 14:10.
3. **Unknowns** — Session ownership, caller identity and the multifactor authentication (MFA) outcome are unverified. Delivery of the notice is unknown.
4. **Owner and action** — The incoming identity analyst takes SD-17 at 14:15 UTC, calls Riley using the internal directory and requests the device and MFA records for the 14:06 session.
5. **Follow-up** — Update SD-17 by 14:30 UTC. Escalate immediately if the verified owner denies the sign-in. If verification is pending, keep the ticket open and name the analyst responsible for the next check.

</details>

**Try a different outcome.** At 14:22 UTC, the verified owner denies the 14:06 sign-in. Which line would you change first, and what would you write?
