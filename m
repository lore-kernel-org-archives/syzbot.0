Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193158;
	b=F79MZj/6YlG9z2bfWQo0oQnehj0N50tWaQTFirl3aTsnAQGbfXvpDhOlUzQdCqJ+kfgw
	 1LtBL05u/17pPIuSWO0GLavPr4FqJ/dGh9VUpWgvKpRPG31BpUVMeL3TLG9Vth/U1BZi+
	 tQuGP9iA48UYCiye70zKstmbmENVx3WoCUAUuXVacIrUcjDqtXiarVzALhWOybggaWrP6
	 fbqr8F7yiX0jSNyR1NcfPCMbxOMRFkje63UUHlKJckKpKEWrt/4J2LI/RB21osFkUW4Z3
	 6Q80uCApJ2qa0mhIP9pFykB4peI9f6RH1cYrciGVeJUV8MFIPVselX0oBJMHUtDwsfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193158;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=yiKnX3ubO6NmKeFrVKl3vOr3fFpLD/ikuXtVKoThHBQ=;
	b=sjQtWcCyde5hBCdnjxed4mq/QA00LdC4UknfnA3CNDHPlITZdBIivnmZDXXUIjRucL04
	 zgBQJhGcMkqnE+Dqq2SL8OqmM50QARhIShGNXvKTk4tpDvCoWkYlDpM95nF5SvWObR1b3
	 l4peO92RzpRu3Smi+nb64W0gjFTxuC+hHtnrWQoHcyZcgKkJGr+O2O166vVweHcaVlNv5
	 LzvXZYsWS8rDvPpo0KB3T0/Tvtz2MrLxr31fk5zzAR9ZzjdgnfACa2SZERj9iSOSv4COi
	 aE6QMRxPfL9FJ2iPhWcTHcYWPKBNlrt0pKBE9zfGhb1tzGfjJ1b4DH8Ugd8F3Y51kyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZKkjnGF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 56D53606A31A
	for <syzbot@lists.linux.dev>; Fri, 25 Dec 2026 10:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZKkjnGF
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D11EE1F000D9;
	Fri, 25 Dec 2026 10:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798193157;
	bh=yiKnX3ubO6NmKeFrVKl3vOr3fFpLD/ikuXtVKoThHBQ=;
	h=From:To:Cc:Subject:Date;
	b=KZKkjnGF90ogvOpzkhXJDQ8UBOvmgeSXQaq+1obIB3kvJydfApBwwIafJkxdW5+6q
	 dVWtdPCf5bbVS48k9oruViELKB4gJlkOTDCWou6O5AITcGvmK7sUBgjIpnt/OMCn+y
	 jCtqxHLaAL3skoGXzCyQA3uhaSCCffIbRqNlKloir2aWNC8N8nkROiKO8rLLQoOOzH
	 6C4sp3lZ1f0lL4uTAaV/5rcugXO27lC9z2F0hRmC1zqm/oYjSbGZq18WwtB0vb+jCl
	 63Xucq85nsMTcMU3dp0mThF83wiADPkKuRYlqs17k8i8a9ibCteoeTxDDNzB2LpCpb
	 yjIrwmiyje8ig==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] nbd: stop reclassifying live user-space sockets
Message-ID: <85a9bb10-cfae-4136-9a18-b008697c7f58@mail.kernel.org>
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
Date: Fri, 25 Dec 2026 10:05:57 +0000 (UTC)

nbd_get_socket() obtains a live, user-accessible socket from a
user-supplied file descriptor via sockfd_lookup(). Both nbd_add_socket()
and nbd_genl_reconnect_sock_cb() pass that socket to
nbd_reclassify_socket(), which invokes sock_lock_init_class_and_name()
after checking sock_allow_reclassification().

sock_lock_init_class_and_name() is not a lockdep-only annotation: it
reinitializes sk->sk_lock.owned, sk->sk_lock.wq, and sk->sk_lock.slock,
calls sk_owner_set(sk, THIS_MODULE), and rewrites both lockdep maps in
place without synchronization. Because sock_allow_reclassification() is
only a lockless snapshot check, user space retaining the open fd (or
softirq packet processing acquiring bh_lock_sock() on a connected TCP
socket) can race with it. When spin_lock_init(&sk->sk_lock.slock) runs
concurrently with lock_sock_nested() (for example from sendmsg() ->
tcp_sendmsg() -> lock_sock()), it resets the held spinlock back to unlocked
(0), causing the subsequent spin_unlock_bh() to report "BUG: spinlock
already unlocked" and "pvqspinlock: lock ... has corrupted value 0x0!".

The same unsynchronized reinitialization can also clear sk->sk_lock.owned
(triggering the !sock_owned_by_user_nocheck(sk) warning in
sock_release_ownership()), wipe sk->sk_lock.wq while tasks wait on it, race
lockdep map updates with look_up_lock_class() (triggering lock class/key
mismatch warnings), and leak module references under CONFIG_PROVE_LOCKING
and CONFIG_MODULES because each call executes __module_get(THIS_MODULE) and
overwrites sk->sk_owner without balancing previous references.

Remove nbd_reclassify_socket(), its nbd_key and nbd_slock_key lockdep keys,
and both call sites in nbd_add_socket() and nbd_genl_reconnect_sock_cb().
Reclassifying under sk_lock or sk_lock.slock would not fix the issue
because lock_sock_nested() inspects dep_map via mutex_acquire() before
taking the spinlock or checking ownership, and
sock_lock_init_class_and_name() reinitializes the held lock itself.

Removing this reclassification restores the false-positive circular locking
dependency involving fs_reclaim, q->io_lockdep_map, and sk_lock that commit
d532cddb6c60 attempted to suppress. Addressing that lockdep report requires
breaking the dependency directly rather than reinitializing a live
socket_lock_t.

Fixes: d532cddb6c60 ("nbd: Reclassify sockets to avoid lockdep circular
dependency")
Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket
lock")
Fixes: 553d28925fde ("nbd: Reclassify sockets in the reconnect path")

Fixes: d532cddb6c60 ("nbd: Reclassify sockets to avoid lockdep circular dependency")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+a45a37fff2932eeed2b7@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a45a37fff2932eeed2b7
Link: https://syzkaller.appspot.com/ai_job?id=13d707eb-82b2-4a95-a37b-da01f62e225d
To: "Jens Axboe" <axboe@kernel.dk>
To: "Josef Bacik" <josef@toxicpanda.com>
To: <linux-block@vger.kernel.org>
To: <nbd@other.debian.org>
To: "Eric Dumazet" <edumazet@google.com>

---
diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index b2b27f90a..65532f138 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1238,42 +1238,6 @@ static struct socket *nbd_get_socket(struct nbd_device *nbd, unsigned long fd,
 	return sock;
 }
 
-#ifdef CONFIG_DEBUG_LOCK_ALLOC
-static struct lock_class_key nbd_key[3];
-static struct lock_class_key nbd_slock_key[3];
-
-static void nbd_reclassify_socket(struct socket *sock)
-{
-	struct sock *sk = sock->sk;
-
-	if (!sock_allow_reclassification(sk))
-		return;
-
-	switch (sk->sk_family) {
-	case AF_INET:
-		sock_lock_init_class_and_name(sk, "slock-AF_INET-NBD",
-					      &nbd_slock_key[0],
-					      "sk_lock-AF_INET-NBD",
-					      &nbd_key[0]);
-		break;
-	case AF_INET6:
-		sock_lock_init_class_and_name(sk, "slock-AF_INET6-NBD",
-					      &nbd_slock_key[1],
-					      "sk_lock-AF_INET6-NBD",
-					      &nbd_key[1]);
-		break;
-	case AF_UNIX:
-		sock_lock_init_class_and_name(sk, "slock-AF_UNIX-NBD",
-					      &nbd_slock_key[2],
-					      "sk_lock-AF_UNIX-NBD",
-					      &nbd_key[2]);
-		break;
-	}
-}
-#else
-static inline void nbd_reclassify_socket(struct socket *sock) {}
-#endif
-
 static int nbd_add_socket(struct nbd_device *nbd, unsigned long arg,
 			  bool netlink)
 {
@@ -1296,7 +1260,6 @@ static int nbd_add_socket(struct nbd_device *nbd, unsigned long arg,
 	sock = nbd_get_socket(nbd, arg, &err);
 	if (!sock)
 		return err;
-	nbd_reclassify_socket(sock);
 
 	if (!netlink && !nbd->task_setup &&
 	    !test_bit(NBD_RT_BOUND, &config->runtime_flags))
@@ -1356,7 +1319,6 @@ static int nbd_genl_reconnect_sock_cb(struct nbd_device *nbd, unsigned long arg)
 	sock = nbd_get_socket(nbd, arg, &err);
 	if (!sock)
 		return err;
-	nbd_reclassify_socket(sock);
 
 	args = kzalloc_obj(*args);
 	if (!args) {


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
