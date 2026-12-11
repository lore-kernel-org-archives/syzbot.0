Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010609;
	b=a0+lkP/oheG5CzmbF88ABenhyu6x5uHUwuxtO9Lxszf5QDLNy/diG3nJkXIfQnwUV8iU
	 vXMS+3l1ZSca8EQgVZLf7oWaEmjE8Z32CKX8tI6Vwfq0h0/dv6L5VJ2QRdSqfzOvLwUk4
	 8j63obP8OZz4FL8E0/PpTVVIEx/sLK/FlJcueYBfoE3gznjCg/wMl1bdWZoPpOcCSdKeQ
	 hHpRslnaeBdyDRNRpY8TjXDGTS/uJnsW3fRDm2Zliz7FS9IxU3gKad4/D8LldRvsaDqJq
	 PJ8NdjER7LMuJU8/OIoScdgG7QgMSxwpSRvEQsE0XACVXLyqAaAtN2evP++hR3cExtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=0KOVm5k+D807WTdyA6xVQB6XSEdQXoZk/Qz5z1kjGyE=;
	b=tskgLHpnie9w43AkBZV00ytx0FcezI1qIJZEQrJuAEncPLaAzDLAmmpjGRjZ5lanRBnV
	 ErD+poDJK8cN7uRpO68Frpcd0pCpFthQsdwWsdX3zLt/tUeOaQCZsUgxjvTefK9L/wmAz
	 EjCRZP8fWL379NG089rqiwWG8SEfmb+dSE7/NBYHbtDtTkoO5G6TBxE+GClfL4lCOBsJp
	 WY4yKMpLbYBN0/hbDquL+eyMcFBngZ5b+BpM1fZF6o7+Ns5Y7KUyIe0ZjTZ3afsMsrFOi
	 uFz5TTFpo4lXqVXexDBrySHoxLNKg2an36GyjFOmuxm9Dft/9aTXL0bKUVR398k+beQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSg5eukJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D3E86606A31A
	for <syzbot@lists.linux.dev>; Fri, 11 Dec 2026 17:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSg5eukJ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 991EC1F01562;
	Fri, 11 Dec 2026 17:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010609;
	bh=0KOVm5k+D807WTdyA6xVQB6XSEdQXoZk/Qz5z1kjGyE=;
	h=From:To:Cc:Subject:Date;
	b=lSg5eukJ3TiXmfuMkaACvd14rHTQKRjEXm44Vdk6OLK2TqXmRrGS0iGGzrqm5x+oo
	 94R/Hr+n8zlILY/MKIPPdM/RB7PlTA5EvQq95LcWHqtY+dj+nYvPdi+mkfTTHVXavS
	 Gl/4Dq26g5z/BCOilQ6i+D380UfIKxWCLkLOEwW6RqjHjgUMCOZ8slu7zKQgjeDXGY
	 C75DFlHNeGkzdyQPbcIGGOw5Ys3IqoG/C84wxwWpomSaduVY3hvM3hAd5vvb4du2CZ
	 B/K+q70sV9/IzNDT/IHhY9ZDtHNS+yihcYlRRW3HR3X8nqVHVvmox/265JVssqLfHm
	 0v97l+xTYDksA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] ppp: serialize channel connect, disconnect, and unregister
Message-ID: <d92935b7-56aa-42ba-8cbd-c7dbae653474@mail.kernel.org>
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
Date: Fri, 11 Dec 2026 17:36:49 +0000 (UTC)

Commit 6a196e83a1a7 ("ppp: disconnect channel before nullifying pch->chan")
and commit febe8012458f ("ppp: remove pch->chan NULL checks from tx path")
rely on the invariant that every channel on ppp->channels has a non-NULL
pch->chan. However, PPPIOCCONNECT and PPPIOCDISCONN in ppp_ioctl() only
serialize with each other via ppp_mutex, while channel drivers invoke
ppp_unregister_channel() without ppp_mutex. Because
ppp_unregister_channel() called ppp_disconnect_channel() before acquiring
pch->chan_sem and pch->downl to clear pch->chan, a concurrent
ppp_connect_channel() could see pch->ppp == NULL and pch->chan != NULL
while unregistration was in progress (during synchronize_net(), between
clearing pch->ppp and unlinking pch->clist, or after ppp_connect_channel()
dropped pch->downl before adding pch->clist) and attach the channel to
ppp->channels just before pch->chan became NULL. Concurrent PPPIOCDISCONN
and ppp_unregister_channel() could also allow unregistration to skip
waiting for list_del_rcu() and synchronize_net(). Subsequent transmit or
forwarding paths such as ppp_push(), ppp_mp_explode(), and
ppp_fill_forward_path() then dereference a NULL pch->chan, causing a kernel
oops (KASAN: null-ptr-deref in ppp_push).

Serialize channel connection, disconnection, and unregistration using the
per-channel mutex pch->chan_sem. Factor out __ppp_disconnect_channel()
requiring pch->chan_sem to be held, acquire pch->chan_sem in
ppp_disconnect_channel(), and hold pch->chan_sem continuously across both
__ppp_disconnect_channel() and setting pch->chan = NULL in
ppp_unregister_channel(). In ppp_connect_channel(), acquire pch->chan_sem
inside pn->all_ppp_mutex around the pch->upl critical section, check
!pch->chan before taking ppp_lock(ppp), and remove the inner pch->downl
lock/unlock since pch->chan cannot be cleared while pch->chan_sem is held.

Using pch->chan_sem avoids acquiring ppp_mutex in ppp_unregister_channel(),
which would cause an AB-BA deadlock with rtnl_lock in PPPoX teardown paths,
and preserves the lock ordering channel.chan_sem -> channel.upl ->
ppp.wlock -> ppp.rlock -> channel.downl. Keeping pch->downl around setting
pch->chan = NULL in ppp_unregister_channel() maintains synchronization with
BH/softirq readers that do not take pch->chan_sem.

Fixes: 6a196e83a1a7 ("ppp: disconnect channel before nullifying pch->chan")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+3b775de8f788645b9a61@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3b775de8f788645b9a61
Link: https://syzkaller.appspot.com/ai_job?id=6543247a-7eff-458b-887c-400f72c9aff6
To: "Andrew Lunn" <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: "Eric Dumazet" <edumazet@kernel.org>
To: "Jakub Kicinski" <kuba@kernel.org>
To: <linux-ppp@vger.kernel.org>
To: <netdev@vger.kernel.org>
To: "Paolo Abeni" <pabeni@redhat.com>
To: "Qingfang Deng" <dqfext@gmail.com>
Cc: "Qingfang Deng" <qingfang.deng@linux.dev>

---
diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index 29847dc4b..09d428cc3 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -175,7 +175,7 @@ struct channel {
 	struct ppp_file	file;		/* stuff for read/write/poll */
 	struct list_head list;		/* link in all/new_channels list */
 	struct ppp_channel *chan;	/* public channel data structure */
-	struct mutex chan_sem;		/* protects `chan' during chan ioctl */
+	struct mutex chan_sem;		/* protects `chan' and serializes connect/disconnect */
 	spinlock_t	downl;		/* protects `chan', file.xq dequeue */
 	struct ppp __rcu *ppp;		/* ppp unit we're connected to */
 	struct net	*chan_net;	/* the net channel belongs to */
@@ -203,8 +203,8 @@ struct ppp_config {
  * Both the ppp.rlock and ppp.wlock locks protect the ppp.channels
  * list and the ppp.n_channels field, you need to take both locks
  * before you modify them.
- * The lock ordering is: channel.upl -> ppp.wlock -> ppp.rlock ->
- * channel.downl.
+ * The lock ordering is: channel.chan_sem -> channel.upl -> ppp.wlock ->
+ * ppp.rlock -> channel.downl.
  */
 
 static DEFINE_MUTEX(ppp_mutex);
@@ -290,6 +290,7 @@ static void ppp_release_interface(struct ppp *ppp);
 static struct ppp *ppp_find_unit(struct ppp_net *pn, int unit);
 static struct channel *ppp_find_channel(struct ppp_net *pn, int unit);
 static int ppp_connect_channel(struct channel *pch, int unit);
+static int __ppp_disconnect_channel(struct channel *pch);
 static int ppp_disconnect_channel(struct channel *pch);
 static void ppp_release_channel(struct channel *pch);
 static int unit_get(struct idr *p, void *ptr, int min);
@@ -3093,11 +3094,12 @@ ppp_unregister_channel(struct ppp_channel *chan)
 	chan->ppp = NULL;
 
 	/*
-	 * This ensures that we have returned from any calls into
-	 * the channel's start_xmit or ioctl routine before we proceed.
+	 * Hold chan_sem across disconnect and clearing pch->chan so the
+	 * channel cannot be reconnected while unregistering and any active
+	 * start_xmit or channel ioctl call has finished before we proceed.
 	 */
-	ppp_disconnect_channel(pch);
 	mutex_lock(&pch->chan_sem);
+	__ppp_disconnect_channel(pch);
 	spin_lock_bh(&pch->downl);
 	pch->chan = NULL;
 	spin_unlock_bh(&pch->downl);
@@ -3602,26 +3604,25 @@ ppp_connect_channel(struct channel *pch, int unit)
 	if (!ppp)
 		goto out;
 	dev = netdev_from_priv(ppp);
+
+	mutex_lock(&pch->chan_sem);
 	spin_lock(&pch->upl);
 	ret = -EINVAL;
 	if (rcu_dereference_protected(pch->ppp, lockdep_is_held(&pch->upl)) ||
 	    rcu_dereference_protected(pch->bridge, lockdep_is_held(&pch->upl)))
 		goto outl;
 
-	ppp_lock(ppp);
-	spin_lock_bh(&pch->downl);
 	if (!pch->chan) {
 		/* Don't connect unregistered channels */
-		spin_unlock_bh(&pch->downl);
-		ppp_unlock(ppp);
 		ret = -ENOTCONN;
 		goto outl;
 	}
+
+	ppp_lock(ppp);
 	if (pch->chan->direct_xmit)
 		dev->priv_flags |= IFF_NO_QUEUE;
 	else
 		dev->priv_flags &= ~IFF_NO_QUEUE;
-	spin_unlock_bh(&pch->downl);
 	if (pch->file.hdrlen > ppp->file.hdrlen)
 		ppp->file.hdrlen = pch->file.hdrlen;
 	hdrlen = pch->file.hdrlen + 2;	/* for protocol bytes */
@@ -3636,6 +3637,7 @@ ppp_connect_channel(struct channel *pch, int unit)
 
  outl:
 	spin_unlock(&pch->upl);
+	mutex_unlock(&pch->chan_sem);
  out:
 	mutex_unlock(&pn->all_ppp_mutex);
 	return ret;
@@ -3645,11 +3647,13 @@ ppp_connect_channel(struct channel *pch, int unit)
  * Disconnect a channel from its ppp unit.
  */
 static int
-ppp_disconnect_channel(struct channel *pch)
+__ppp_disconnect_channel(struct channel *pch)
 {
 	struct ppp *ppp;
 	int err = -EINVAL;
 
+	lockdep_assert_held(&pch->chan_sem);
+
 	spin_lock(&pch->upl);
 	ppp = rcu_replace_pointer(pch->ppp, NULL, lockdep_is_held(&pch->upl));
 	spin_unlock(&pch->upl);
@@ -3667,6 +3671,17 @@ ppp_disconnect_channel(struct channel *pch)
 	return err;
 }
 
+static int
+ppp_disconnect_channel(struct channel *pch)
+{
+	int err;
+
+	mutex_lock(&pch->chan_sem);
+	err = __ppp_disconnect_channel(pch);
+	mutex_unlock(&pch->chan_sem);
+	return err;
+}
+
 /* Purge after the grace period: a late ppp_input() may still queue an
  * skb on pch->file.rq before the last RCU reader drains.
  */


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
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
