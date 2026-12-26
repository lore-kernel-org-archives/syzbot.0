Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303965;
	b=ac/vNjOiSxbR+DjR8LlQe6nR0zYQuzahVp5pKSltfxPmCvQMit/0aISobQyL6h3rpXaY
	 uqRgr2C6kVZuYsJDSZJ9RK/jO/RY/WGk25wgjtJOpT1RxQ3TVA2SCTHQ5+eXgKklxv7rf
	 QEBsjNllzma4uaPhZDnQGkZhTG8zhjjIilZYsAP+zfZlSYjhp4twx4HWYWGIMlaeXnQ4T
	 Lg8089V0hUCn4HPJHpngbyZcGHHx+mElDcrUHIKYxZheV505a9PFWI79B1VLKb4uN+Ol2
	 EVyP0L5Rgiq14u/kfuzjPS5saDjTcUa9SfkmUnUK/xsMPdC/b2cnwRbLTkXKNfxoysg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303965;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=Fc8SP7rYeVE7vFT8aqtC1SlGb1EsUEfbNvrFDPxdfd8=;
	b=RNqzHUYPjEgCthhzbttZNX4bZP4ANbNwqHEohN8kCeVP919B0gzvfEGhRKZUiweEDTP5
	 wYfYIpL/qpKwKRx08mwdtAreCQPXSbL1F95fuySaxpXU3zLEiobrDAcqj5Hbiz56J2HzA
	 gIcZ3VokJuYGkqELRVmkRBra/yXrslx9FURJUd7i9REGlg23ElJfU4XjB4KA7lUwxL/Fi
	 5x8IBksxTNXTIwn7UNQ849lLpTs44op3RZ+edDZR16MW35ao6hhnFWWiQvussx2j7LY72
	 /HXOR6TCP9dutNEbtspjoGW0TcKfeyrh2BvSukjfXt/2bakj255kNdZGSPpS2StacSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imssLGtG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4DBEF606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 16:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imssLGtG
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 756781F000D9;
	Sat, 26 Dec 2026 16:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798303964;
	bh=Fc8SP7rYeVE7vFT8aqtC1SlGb1EsUEfbNvrFDPxdfd8=;
	h=From:To:Cc:Subject:Date;
	b=imssLGtGkXnGzMJ3EVitCfEG6L7+oY8nif0LURKOlZFDOrdXA0L0NrtkDvkbjKHyz
	 PR0wTf9o8bur/LicP3ABr77+wyL7o5wHhwCIgSDKb4/5AoOH522mAHNW588Oyc5T4t
	 U0U2EBnMiTCoPqJwr3RtpPk0l7IO2miCwVihqTe4eQwNR5RKj4eIwBlmg0u0E/Ygnd
	 343Te92t6h4czQSU3joffPOxk0OGJfRT93h8MkqukV90u8Fh7EddyiWuwQ1pBTZ0MB
	 +0g+FcD4tcl3KpVZilNKrzBPAbh+4l7H1arISmtPZ6u1dkoUMkUP/MvcQE+wvX5VyD
	 UnDtMf4KT9hiw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] wifi: cfg80211: hold wiphy mutex throughout WEXT scan handlers
Message-ID: <d0e7c9ac-8cae-46c5-b980-1aae522e5624@mail.kernel.org>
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
Date: Sat, 26 Dec 2026 16:52:44 +0000 (UTC)

rdev->scan_req and rdev->scan_msg are protected by rdev->wiphy.mtx, not
RTNL, since commit a05829a7222e ("cfg80211: avoid holding the RTNL when
calling the driver"). However, cfg80211_wext_siwscan(), called under
rtnl_lock() by wext_ioctl_dispatch(), checks rdev->scan_req and
rdev->scan_msg before acquiring rdev->wiphy.mtx and then allocates and
populates the scan request. A concurrent NL80211_CMD_TRIGGER_SCAN (which
does not hold RTNL) or cfg80211_conn_scan() can start a scan in between.
When cfg80211_wext_siwscan() later acquires rdev->wiphy.mtx, it
unconditionally overwrites rdev->scan_req without rechecking, fails in
rdev_scan() with -EBUSY, and resets rdev->scan_req to NULL, orphaning the
in-flight scan request. When that scan completes in cfg80211_scan_done(),
it hits WARN_ON(intreq != rdev->scan_req && intreq != rdev->int_scan_req),
and ___cfg80211_scan_done() returns early because rdev->scan_req is NULL,
leaking the scan request and its net_device reference (and leaving
rdev->int_scan_req behind for split 6 GHz scans). Similarly,
cfg80211_wext_giwscan() checks rdev->scan_req and rdev->scan_msg without
holding rdev->wiphy.mtx.

Acquire guard(wiphy)(&rdev->wiphy) immediately after validating rdev in
both cfg80211_wext_siwscan() and cfg80211_wext_giwscan(), and remove the
narrower inner scoped_guard(wiphy, &rdev->wiphy) block in
cfg80211_wext_siwscan() so the mutex is not re-acquired. This eliminates
the check-then-set race on rdev->scan_req and rdev->scan_msg and also
serializes channel enumeration in cfg80211_wext_siwscan() under
rdev->wiphy.mtx. Update the stale locking comment on scan_req in struct
cfg80211_registered_device from RTNL to wiphy.mtx, and add
lockdep_assert_held(&rdev->wiphy.mtx) to cfg80211_scan() and
cfg80211_sched_scan_req_possible().

Lock ordering remains safe: wext_ioctl_dispatch() holds rtnl_lock(), and
acquiring rdev->wiphy.mtx before rdev->bss_lock (in
ieee80211_scan_results()) matches the established rtnl_mutex -> wiphy.mtx
-> bss_lock hierarchy used in nl80211_pre_doit() and
___cfg80211_scan_done(). The callers of cfg80211_scan()
(cfg80211_conn_scan() and nl80211_trigger_scan()) and
cfg80211_sched_scan_req_possible() (nl80211_start_sched_scan()) already
hold rdev->wiphy.mtx.

Fixes: a05829a7222e ("cfg80211: avoid holding the RTNL when calling the driver")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+04d33650a5fff310512a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=04d33650a5fff310512a
Link: https://syzkaller.appspot.com/ai_job?id=e2956f69-ebe5-4fc9-9ad9-8356ad76cbc7
To: "Johannes Berg" <johannes@sipsolutions.net>
To: <linux-wireless@vger.kernel.org>
To: "Johannes Berg" <johannes.berg@intel.com>

---
diff --git a/net/wireless/core.h b/net/wireless/core.h
index e70a4f679..daa55067e 100644
--- a/net/wireless/core.h
+++ b/net/wireless/core.h
@@ -93,7 +93,7 @@ struct cfg80211_registered_device {
 	struct rb_root bss_tree;
 	u32 bss_generation;
 	u32 bss_entries;
-	struct cfg80211_scan_request_int *scan_req; /* protected by RTNL */
+	struct cfg80211_scan_request_int *scan_req; /* protected by wiphy.mtx */
 	struct cfg80211_scan_request_int *int_scan_req;
 	struct sk_buff *scan_msg;
 	struct list_head sched_scan_req_list;
diff --git a/net/wireless/scan.c b/net/wireless/scan.c
index 09ed5d786..731705d5d 100644
--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -1076,6 +1076,8 @@ int cfg80211_scan(struct cfg80211_registered_device *rdev)
 	u32 n_channels = 0, idx, i;
 	int err;
 
+	lockdep_assert_held(&rdev->wiphy.mtx);
+
 	if (!(rdev->wiphy.flags & WIPHY_FLAG_SPLIT_SCAN_6GHZ)) {
 		rdev_req->req.first_part = true;
 		return rdev_scan(rdev, rdev_req);
@@ -1291,6 +1293,8 @@ int cfg80211_sched_scan_req_possible(struct cfg80211_registered_device *rdev,
 	struct cfg80211_sched_scan_request *pos;
 	int i = 0;
 
+	lockdep_assert_held(&rdev->wiphy.mtx);
+
 	list_for_each_entry(pos, &rdev->sched_scan_req_list, list) {
 		/* request id zero means legacy in progress */
 		if (!i && !pos->reqid)
@@ -3603,6 +3607,8 @@ int cfg80211_wext_siwscan(struct net_device *dev,
 	if (IS_ERR(rdev))
 		return PTR_ERR(rdev);
 
+	guard(wiphy)(&rdev->wiphy);
+
 	if (rdev->scan_req || rdev->scan_msg)
 		return -EBUSY;
 
@@ -3709,18 +3715,16 @@ int cfg80211_wext_siwscan(struct net_device *dev,
 
 	eth_broadcast_addr(creq->req.bssid);
 
-	scoped_guard(wiphy, &rdev->wiphy) {
-		rdev->scan_req = creq;
-		err = rdev_scan(rdev, creq);
-		if (err) {
-			rdev->scan_req = NULL;
-			/* creq will be freed below */
-		} else {
-			nl80211_send_scan_start(rdev, dev->ieee80211_ptr);
-			/* creq now owned by driver */
-			creq = NULL;
-			dev_hold(dev);
-		}
+	rdev->scan_req = creq;
+	err = rdev_scan(rdev, creq);
+	if (err) {
+		rdev->scan_req = NULL;
+		/* creq will be freed below */
+	} else {
+		nl80211_send_scan_start(rdev, dev->ieee80211_ptr);
+		/* creq now owned by driver */
+		creq = NULL;
+		dev_hold(dev);
 	}
 
  out:
@@ -4086,6 +4090,8 @@ int cfg80211_wext_giwscan(struct net_device *dev,
 	if (IS_ERR(rdev))
 		return PTR_ERR(rdev);
 
+	guard(wiphy)(&rdev->wiphy);
+
 	if (rdev->scan_req || rdev->scan_msg)
 		return -EAGAIN;
 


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
