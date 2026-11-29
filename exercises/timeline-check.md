# Which sign-in happened first?

[Try the two-row exercise](../README.md#three-minute-timeline-check) before opening the answer.

<details>
<summary>Show the timeline and check my reasoning</summary>

**A happened first, at 09:01:10 UTC.** B’s portal timestamp is 14:32:40 at UTC+05:30. Subtract five hours and thirty minutes to get 09:02:40 UTC. The success happened 90 seconds after the failure.

| Record | Portal event (UTC) | Collector receipt (UTC) | Delivery delay |
|---|---|---|---:|
| A · Failure | 09:01:10 | 09:02:48 | 98 seconds |
| B · Success | 09:02:40 | 09:02:42 | 2 seconds |

The collector saw B six seconds before A. An analyst looking at the queue at 09:02:44 could already see the success while the earlier failure was still in transit. Both records refer to the same account. Neither identifies who entered the password.

</details>

## Timestamp field guide

| To answer this question | Use this field | Check before drawing a conclusion |
|---|---|---|
| In what order did the actions occur? | The source event time with its UTC offset | Convert both values to UTC, retain the date, and check whether the source clocks agree. |
| What could an analyst have seen at a given moment? | The collector receipt time | Check whether the dashboard adds a further indexing delay. The exercise assumes immediate indexing. |
| How late did a record arrive? | Receipt time minus event time, both in UTC | Clock differences can distort the result. A negative delay is a reason to check the clocks and field definitions. |

**If an offset is missing:** Keep the original value, mark its time zone as unknown, and look up the source system’s setting for that date. If the uncertainty could reverse the order, record both possibilities in the case notes.

**Try one more.** A portal records a failure at 00:03 on 30 November at UTC+05:30. Which UTC date should you search?

<details>
<summary>Check the date</summary>

Search 29 November at 18:33 UTC. Subtracting the offset crosses midnight.

</details>

[Share your answer or a field you would check](https://github.com/JijoShibu/soc-auth-investigation/issues/3) · [Continue to the nine-event investigation](../challenge.md)
