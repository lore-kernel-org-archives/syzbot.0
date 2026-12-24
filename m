Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105286;
	b=33EJ2m5PdhKSk1dNw+/+4MvUUL9B/R4uXGa2qPcabrsYe5fpY8l7KspVWlF1dV0zvwnI
	 FM1hlVM70lBucF4jZ4M7QKTy/BL3ZKeNlM6MWHFUFan2gHXXz8cXzLk7FQVEJ9SUFtJP0
	 33KKLU3ZNPTYX3LqRDGLBL4XHniadievznpyHnC4TxAx4sqqOmuTLEMvPJWUmvgqqtrq9
	 DD3tJxaWdVcFvcB7dz42bb0edXQINyWEbBh4ucCKTGktd3ab2cX6J06R0E6VlBS5ScGl2
	 NPfP9h41Aue2obkz0y6OMwrFm20ytt5UtWRcHc7oE4AhiCt/gJnzPEw6ebNG6uU2VSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105286;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=35+PPri42tA6/iGA9u5pR7L/5OfFPNqBOvgCskz7zKk=;
	b=rFZeHCqooVu2AcqaX6PWZvcdFguRejIeEVgMxSClLffzVTrK2uyvgIZcRcttH0aMTVMy
	 2gcivtz2Ltp3CKf/5yzoUUqppXHivLwxEDsxEH6P/RdnK6TYvvqYjFw3QG2jP9ACzafMx
	 hG7OR5ooQOYEbvV3/isGH0z3Mg/g7nk8A6L+Vd4KuOEaEA/HRIlnCGBg5Engy5H/b9Xvh
	 bilC9R0jbMjMyX9j7MKKWXAFJfLdKYbGF2WgQpyn+888tfjnO/ryYvDN6a1VIvn+Raq6N
	 Y/Nh2Rs+7AbcWBFgeRyDMXS67uIv6Pgyz81vYpZ9rnzWZg91GbvTldA+/aWajvaosWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeZ0o1sv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2737A606A31A
	for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 09:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeZ0o1sv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 735911F000D9;
	Thu, 24 Dec 2026 09:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105285;
	bh=35+PPri42tA6/iGA9u5pR7L/5OfFPNqBOvgCskz7zKk=;
	h=From:To:Cc:Subject:Date;
	b=aeZ0o1sv1sxmHPTJrqQ72TqVzzkINWHqcDKR7gmCIRyAjwJi5m3aka3oKl3m0tBD2
	 hfhgevJaY2c3fA/IxAvDHdHWGunFgc8q+T0bHA54GyiKMvpl164fbov0KR9yGFz191
	 /HZMB5PIqXbuFpTtSk6sLaTG38F5i9TKOlnA7mmeZZEpXb4iudo/glNg3/mnlFqN+7
	 WjuNKdWj1ADQclMInnIiuwbb6kNhmWgcfWxl73z44C3lr10FGH5PYdBFngTH90WsY4
	 UodRXe+wr7YCf+QAiAAJpJK3blXFyZ5SngHKrCO3gLx8fJbdKke4Gw3LeE9Cp30DPs
	 Qik65axww7qdw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] wifi: cfg80211: avoid NULL deref in NETDEV_ASSIGN trace macro
Message-ID: <05ddf2a3-695e-4a13-8959-83ef0e0502b4@mail.kernel.org>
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
Date: Thu, 24 Dec 2026 09:41:25 +0000 (UTC)

The rdev_set_monitor_channel tracepoint crashes with a NULL pointer
dereference in NETDEV_ASSIGN when the cfg80211:rdev_set_monitor_channel
trace event is enabled and rdev_set_monitor_channel() is called with a NULL
struct net_device pointer.

Commit 9c4f83092775 ("wifi: cfg80211: pass net_device to
.set_monitor_channel") added a net_device parameter to
rdev_set_monitor_channel() and used NETDEV_ASSIGN in
TRACE_EVENT(rdev_set_monitor_channel). However, nl80211_set_wiphy() can
legitimately invoke __nl80211_set_channel() with a NULL netdev (when
NL80211_ATTR_IFINDEX is omitted, or when nl80211_can_set_dev_channel(wdev)
is false), which passes NULL through cfg80211_set_monitor_channel() and
rdev_set_monitor_channel() into trace_rdev_set_monitor_channel(). Because
NETDEV_ASSIGN unconditionally reads netdev->name and netdev->ifindex,
memcpy() reads from offset 0x120 of a NULL pointer and triggers a KASAN
NULL-ptr-deref.

Update NETDEV_ASSIGN in net/wireless/trace.h to guard the dereference with
!IS_ERR_OR_NULL(netdev), matching the existing WDEV_ASSIGN helper. When
netdev is NULL or an error pointer, zero-fill the full IFNAMSIZ-byte name
array with memset() and set ifindex to 0 so uninitialized trace ring-buffer
memory is not exposed in raw trace records.

This protects rdev_set_monitor_channel as well as all other trace events
using NETDEV_ASSIGN without changing the trace event layout or format
string (NULL entries print as netdev:(0)).

Fixes: 9c4f83092775 ("wifi: cfg80211: pass net_device to
.set_monitor_channel")

Fixes: 9c4f83092775 ("wifi: cfg80211: pass net_device to .set_monitor_channel")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+67f1c9765dc89db0c95a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=67f1c9765dc89db0c95a
Link: https://syzkaller.appspot.com/ai_job?id=22bd17d1-c347-4650-b522-1d8754889961
To: "Johannes Berg" <johannes@sipsolutions.net>
To: <linux-wireless@vger.kernel.org>
To: "Felix Fietkau" <nbd@nbd.name>

---
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index 31000ffeb..191f93a07 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -39,10 +39,15 @@
 
 #define NETDEV_ENTRY	__array(char, name, IFNAMSIZ) \
 			__field(int, ifindex)
-#define NETDEV_ASSIGN					       \
-	do {						       \
-		memcpy(__entry->name, netdev->name, IFNAMSIZ); \
-		(__entry->ifindex) = (netdev->ifindex);	       \
+#define NETDEV_ASSIGN						       \
+	do {							       \
+		if (!IS_ERR_OR_NULL(netdev)) {			       \
+			memcpy(__entry->name, netdev->name, IFNAMSIZ); \
+			__entry->ifindex = netdev->ifindex;	       \
+		} else {					       \
+			memset(__entry->name, 0, IFNAMSIZ);	       \
+			__entry->ifindex = 0;			       \
+		}						       \
 	} while (0)
 #define NETDEV_PR_FMT	"netdev:%s(%d)"
 #define NETDEV_PR_ARG	__entry->name, __entry->ifindex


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
