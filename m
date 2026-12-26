Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798289145;
	b=C52wRdRURqFD3XU5KsQKjj3X8iGt0NyXY8KpdxWIPSO30jgTJh63v3E7nBglaFvdtPSQ
	 H+LRK+t2DYhABpIRmS+5teuX94vYbnPBIG+dEdQlmmgSFzwZWReTylVA24WLxuDZG8Ljp
	 76GNia3+pjKi9LlCUv0RGzByQhTFtwSadhi/a+H1db8pYB1InQIUPsKjI57dWe/HgMZii
	 ouniEi2RvNyUIslJFwXQJ8dT6a/vnycQHXwDa9r8/8gXJKmH+85RAOhhauGtqEKveXN6K
	 xblUCVvjhu2xYnpvyfG66xiSVG3lasLTcUnRU7NUP0YhCWbBNnUIA5GqFTW9ir584kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798289145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=AgWk/P/UNk+C/f6cXflVqBVkaRQ4UZgW62eEQ+bkL0c=;
	b=zt2GBBsk8eYOMSgnceJJTTxLT3LrqHp3kS8U/Xwwz4x6EKVTpprhEwYwA4zgb1Qgu7XP
	 drjNwyPui07AU8TxLU7OG44nTVnKNGu4YWjD6bjjMWry9SoAjgJX0lhCqQgkx9MZWoHr9
	 foLD9rEXS1JM8tvcDE5hxsXf8RNWY10Wcs7fjPHSyijuI5cgsU9Bh2rKZ/Q/tvhbrlxFj
	 iKdJcU8MA/E8e6k6AHvSO09iz07AQypwi9BmWeXSqJYer9jqMzmvZBGP6tTW549hPSdLt
	 VYtWvRs4Rok5rLr+j4/+JWfSEVJmKd/5yQhCloR9qw2rYvQ6jHXD/3dZk8E1XSIHgsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9SKz5Xg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1282A606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 12:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9SKz5Xg
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4CD3F1F000D9;
	Sat, 26 Dec 2026 12:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798289144;
	bh=AgWk/P/UNk+C/f6cXflVqBVkaRQ4UZgW62eEQ+bkL0c=;
	h=From:To:Cc:Subject:Date;
	b=O9SKz5XgWOl2lUHUx9E2E+HX+APygnTuGJc1b7l2DLw36ym8qbphXaif/09PlAx1G
	 vywvLnUxI8j2svO16c/ggTFNO+1jk7s+nC/AJoJakX+cobz2GRRcRyqHx58UKCy4bQ
	 vyBsStX8aFum77O6ZzsMILsmOiCGLlunEwPfSqDpELK+lNVHF7w7NUesTI0/7piJtJ
	 TAaYQfStDmMGmYEpo62ZXIzJI4skv8IN2pSnqlWoT99tZf/znVtCyRKOSZSdKxYJ22
	 KmpT1xXyJgl+EUJaAx/C8m7aSPHM8dhRb/itWHj4jPAZArw68kZ9n2/0ED296rjGLY
	 cJgHEa9KFqRQw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] wifi: mac80211: drain tasklet and serialize hwsim stop with RX
Message-ID: <584e55da-d7c7-452d-bc8c-524ea8f2d154@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Sat, 26 Dec 2026 12:45:44 +0000 (UTC)

When stopping a device, drv_stop() uses tasklet_disable() followed by
tasklet_enable() before clearing local->started, which only waits for a
currently running tasklet (TASKLET_STATE_RUN) and not one that is already
scheduled (TASKLET_STATE_SCHED). If a frame is queued via
ieee80211_rx_irqsafe() after ieee80211_stop_device() runs
ieee80211_handle_queued_frames() but before local->ops->stop() completes,
local->tasklet can remain pending across drv_stop() and run later once
local->started is false, triggering WARN_ON(!local->started) in
ieee80211_rx_list(). In addition, mac80211_hwsim_stop() only clears
data->started under data->mutex, leaving races against
mac80211_hwsim_tx_frame_no_nl() (which checks data2->started and calls
mac80211_hwsim_rx() under hwsim_radio_lock without data2->mutex) and
hwsim_tx_info_frame_received_nl() (which dequeues from data2->pending and
calls ieee80211_tx_status_irqsafe() without holding data2->mutex or
checking data2->started), allowing frames or TX status to be queued after
mac80211_hwsim_stop() returns.

Replace tasklet_disable()/tasklet_enable() in drv_stop() with
tasklet_kill() so both running and already-scheduled tasklet work finishes
before local->started is cleared, and also call tasklet_kill() on the error
path of drv_start() before clearing local->started. Because draining queued
TX status messages during drv_stop() can still queue wiphy work (for
example during suspend when interfaces remain marked running), flush the
wiphy work queue with wiphy_work_flush() after clearing local->started, and
guard the IEEE80211_TX_INTFL_MLME_CONN_TX handling in
ieee80211_report_used_skb() with ieee80211_sdata_running(sdata) to avoid
queuing sdata->work or status skbs for stopped interfaces.

In mac80211_hwsim, update data->started in mac80211_hwsim_start() and
mac80211_hwsim_stop() under data->mutex with a nested spinlock_bh on
hwsim_radio_lock, preserving the existing lock order and serializing stop
against both the netlink RX path and in-kernel frame delivery. In
hwsim_tx_info_frame_received_nl(), acquire data2->mutex via guard(mutex)
and return -EINVAL if !data2->started before dequeuing from data2->pending
and reporting TX status, replacing the goto out error paths with direct
returns.

Fixes: ea77f12f2cc0 ("mac80211: remove tasklet enable/disable")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+505d33928fcf6b897e67@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=505d33928fcf6b897e67
Link: https://syzkaller.appspot.com/ai_job?id=3439b047-6d2e-4044-bfcf-725555803603
To: "Johannes Berg" <johannes@sipsolutions.net>
To: <linux-wireless@vger.kernel.org>

---
diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index 49ec2948c..c78b5569f 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -2322,8 +2322,12 @@ void ieee80211_hwsim_wake_tx_queue(struct ieee80211_hw *hw,
 static int mac80211_hwsim_start(struct ieee80211_hw *hw)
 {
 	struct mac80211_hwsim_data *data = hw->priv;
+
 	wiphy_dbg(hw->wiphy, "%s\n", __func__);
-	data->started = true;
+	scoped_guard(mutex, &data->mutex) {
+		scoped_guard(spinlock_bh, &hwsim_radio_lock)
+			data->started = true;
+	}
 	return 0;
 }
 
@@ -2335,11 +2339,13 @@ static void mac80211_hwsim_stop(struct ieee80211_hw *hw, bool suspend)
 	int i;
 
 	/*
-	 * Serialise against wmediumd userspace, so no more frames
-	 * can be handed to mac80211 after this returns.
+	 * Serialise against wmediumd userspace and in-kernel frame delivery,
+	 * so no more frames can be handed to mac80211 after this returns.
 	 */
-	scoped_guard(mutex, &data->mutex)
-		data->started = false;
+	scoped_guard(mutex, &data->mutex) {
+		scoped_guard(spinlock_bh, &hwsim_radio_lock)
+			data->started = false;
+	}
 
 	for (i = 0; i < ARRAY_SIZE(data->link_data); i++)
 		hrtimer_cancel(&data->link_data[i].beacon_timer);
@@ -6450,7 +6456,7 @@ static int hwsim_tx_info_frame_received_nl(struct sk_buff *skb_2,
 	    !info->attrs[HWSIM_ATTR_COOKIE] ||
 	    !info->attrs[HWSIM_ATTR_SIGNAL] ||
 	    !info->attrs[HWSIM_ATTR_TX_INFO])
-		goto out;
+		return -EINVAL;
 
 	src = (void *)nla_data(info->attrs[HWSIM_ATTR_ADDR_TRANSMITTER]);
 	hwsim_flags = nla_get_u32(info->attrs[HWSIM_ATTR_FLAGS]);
@@ -6459,17 +6465,22 @@ static int hwsim_tx_info_frame_received_nl(struct sk_buff *skb_2,
 
 	data2 = get_hwsim_data_ref_from_addr(src);
 	if (!data2)
-		goto out;
+		return -EINVAL;
 
 	if (!hwsim_virtio_enabled) {
 		if (hwsim_net_get_netgroup(genl_info_net(info)) !=
 		    data2->netgroup)
-			goto out;
+			return -EINVAL;
 
 		if (info->snd_portid != data2->wmediumd)
-			goto out;
+			return -EINVAL;
 	}
 
+	guard(mutex)(&data2->mutex);
+
+	if (!data2->started)
+		return -EINVAL;
+
 	/* look for the skb matching the cookie passed back from user */
 	spin_lock_irqsave(&data2->pending.lock, flags);
 	skb_queue_walk_safe(&data2->pending, skb, tmp) {
@@ -6488,7 +6499,7 @@ static int hwsim_tx_info_frame_received_nl(struct sk_buff *skb_2,
 
 	/* not found */
 	if (!found)
-		goto out;
+		return -EINVAL;
 
 	txi = IEEE80211_SKB_CB(skb);
 	freq = (uintptr_t)txi->rate_driver_data[1];
@@ -6531,9 +6542,6 @@ static int hwsim_tx_info_frame_received_nl(struct sk_buff *skb_2,
 
 	ieee80211_tx_status_irqsafe(data2->hw, skb);
 	return 0;
-out:
-	return -EINVAL;
-
 }
 
 static int hwsim_cloned_frame_received_nl(struct sk_buff *skb_2,
diff --git a/net/mac80211/driver-ops.c b/net/mac80211/driver-ops.c
index 9190fa111..e5eae3562 100644
--- a/net/mac80211/driver-ops.c
+++ b/net/mac80211/driver-ops.c
@@ -27,8 +27,10 @@ int drv_start(struct ieee80211_local *local)
 	ret = local->ops->start(&local->hw);
 	trace_drv_return_int(local, ret);
 
-	if (ret)
+	if (ret) {
+		tasklet_kill(&local->tasklet);
 		local->started = false;
+	}
 
 	return ret;
 }
@@ -46,12 +48,13 @@ void drv_stop(struct ieee80211_local *local, bool suspend)
 	trace_drv_return_void(local);
 
 	/* sync away all work on the tasklet before clearing started */
-	tasklet_disable(&local->tasklet);
-	tasklet_enable(&local->tasklet);
+	tasklet_kill(&local->tasklet);
 
 	barrier();
 
 	local->started = false;
+
+	wiphy_work_flush(local->hw.wiphy, NULL);
 }
 
 int drv_add_interface(struct ieee80211_local *local,
diff --git a/net/mac80211/status.c b/net/mac80211/status.c
index 414979e2a..73a0ee27e 100644
--- a/net/mac80211/status.c
+++ b/net/mac80211/status.c
@@ -790,7 +790,7 @@ static void ieee80211_report_used_skb(struct ieee80211_local *local,
 
 		if (!sdata) {
 			skb->dev = NULL;
-		} else if (!dropped) {
+		} else if (!dropped && ieee80211_sdata_running(sdata)) {
 			/* Check to see if packet is a TDLS teardown packet */
 			if (ieee80211_is_data(hdr->frame_control) &&
 			    (ieee80211_get_tdls_action(skb) ==


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).
Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
