Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296644;
	b=lZH9gUQMf4V8h36zc1Gbm0vYOy5NJ7lxe0W0wwppWeZ8Kp73IAgKIvSzwSIE1RVsmAhM
	 uLJTUNfrrcxPu27UJQMHUiZiS8G4Hu5zXthFpvKBZkC3JbedAu44m5rfYUJdEY3QXdK4Y
	 xX2/jTFL9N2PVZ9CUyJlrF1xiJES4Z7vzxsmSr7U/ta+LShtp4fCJCEuNVpa7TjCV+1y1
	 saIaDqtQNxxjAyX68otgmBHJ7qEOHG27AoOZUr2JL9GyXSkc6CmfdK+gw9qcfjHe2Dw3x
	 NF05fVVgI4Wq+RVIJ+BHosHAdHMiG7aPPSRSUtX4XAwPCcQ5iCfslLbu+Yq7vlw5o9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296644;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=cwae3LEdkBxckc/Ghe9KjK5xupg9xeaH9z20YwJGcFY=;
	b=kybqVxv11tC7ECuSPda6OkZtz1pf/nLzWJNfBQiy5Bjk1uYehBLqIeusgE/SuPG/szRw
	 grnaBpz8MaihzIOgsAwFEl94l+r2u+7Vy8C5FQ87vjvrJVE01eszrOBnRWeuW7KjuV+GW
	 Izv1IIYU2MsyQcjiiuQfFSNQ0QBXoLgwHL1d1XtucdIgDGCHQGp14vfMrbvEumqxR7HDW
	 PWtyofLtmIA3llLCi/aBKTs3dTZycB4JQjD+r+hjro6KKSCSd3uK63+sygO8T8Bsz3uM/
	 UNgAf2BK4oZZbbsfXk4NlrfyT4/OaotK++xtXaHEYcSS9FU8D5JdMQpLBjimswMOMmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdJY9g9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A4FCB606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 14:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdJY9g9Y
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 32F881F000DA;
	Sat, 26 Dec 2026 14:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798296644;
	bh=cwae3LEdkBxckc/Ghe9KjK5xupg9xeaH9z20YwJGcFY=;
	h=From:To:Cc:Subject:Date;
	b=TdJY9g9YJmFedXmaQeLJ6Y5RRnQFipTt2HcdYBrZCze70HqR6qvJF2fyzBG86OxCq
	 GYNXPsp27ynsx5qVJkod+Lbdpsx8PFnFh1I16UA325pRYdmUl1htBuno03VMDh8nc4
	 OFGfSl2lb6ClS/xoVFcZVC2eDItEZ/9iiPWQLrbHexJ19vOWnA+Mdh2gCRiVIXMazy
	 AB3NmCbeBpBubMu52ecpuN2kLVF4kLbC4ifPAQmo4meQdhLMupFntPfj+vbIiKG7ft
	 MQHqB+A7mmtAic43aRKJ2Ac74YhEhYE1vMVG4B4S6Xh5po0tk1BW48r0UqlIylYMo0
	 cJJFO4ufkJ4Jw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] afs: Zero-initialize sockaddr_rxrpc in afs_merge_fs_addr{4,6}()
Message-ID: <b75bedaf-086a-4150-b5a3-9669e5ed886d@mail.kernel.org>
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
Date: Sat, 26 Dec 2026 14:50:44 +0000 (UTC)

Commit 72904d7b9bfb ("rxrpc, afs: Allow afs to pin rxrpc_peer objects")
moved struct sockaddr_rxrpc srx from afs_addr_list onto the stack in
afs_merge_fs_addr4() and afs_merge_fs_addr6() without zero-initializing it.
As a result, afs_merge_fs_addr6() leaves srx_service, sin6_flowinfo, and
sin6_scope_id uninitialized, while afs_merge_fs_addr4() leaves srx_service,
sin.__pad, and the unused tail of the transport union uninitialized before
passing &srx to rxrpc_kernel_lookup_peer().

When creating a new peer, rxrpc_create_peer() copies the entire struct
sockaddr_rxrpc into peer->srx with memcpy(), and rxrpc_lookup_peer() queues
it on rxnet->peer_keepalive_new. rxrpc_validate_address() does not clear
srx_service, sin6_flowinfo, or sin6_scope_id, and because it subtracts
offsetof(struct sockaddr_rxrpc, transport) from len before comparing
against tail, it also leaves the last 8 bytes of the transport union
uncleared for AF_INET. When rxrpc_peer_keepalive_worker() later calls
rxrpc_send_keepalive(), do_udp_sendmsg() passes &peer->srx.transport to
udpv6_sendmsg(), which reads the uninitialized sin6->sin6_scope_id and
triggers BUG: KMSAN: uninit-value in udpv6_sendmsg. For scoped IPv6
addresses, a non-zero uninitialized sin6_scope_id can also set
fl6->flowi6_oif to an arbitrary value.

Zero-initialize srx with memset(&srx, 0, sizeof(srx)) in both
afs_merge_fs_addr4() and afs_merge_fs_addr6() immediately after the
alist->nr_addrs >= alist->max_addrs guard and before populating individual
fields. This clears all fields and union padding before
rxrpc_kernel_lookup_peer() copies srx into peer->srx, while avoiding
unnecessary zeroing on the early-return path.

Fixes: 72904d7b9bfb ("rxrpc, afs: Allow afs to pin rxrpc_peer objects")

Fixes: 72904d7b9bfb ("rxrpc, afs: Allow afs to pin rxrpc_peer objects")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+a48ba6309a042eb2d7ec@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a48ba6309a042eb2d7ec
Link: https://syzkaller.appspot.com/ai_job?id=9d4aed0b-a88f-49f7-a8a9-cd776a54dd86
To: "David Howells" <dhowells@redhat.com>
To: <linux-afs@lists.infradead.org>
To: "Marc Dionne" <marc.dionne@auristor.com>

---
diff --git a/fs/afs/addr_list.c b/fs/afs/addr_list.c
index 73195d76b..5fd0282c6 100644
--- a/fs/afs/addr_list.c
+++ b/fs/afs/addr_list.c
@@ -290,6 +290,7 @@ int afs_merge_fs_addr4(struct afs_net *net, struct afs_addr_list *alist,
 	if (alist->nr_addrs >= alist->max_addrs)
 		return 0;
 
+	memset(&srx, 0, sizeof(srx));
 	srx.srx_family = AF_RXRPC;
 	srx.transport_type = SOCK_DGRAM;
 	srx.transport_len = sizeof(srx.transport.sin);
@@ -334,6 +335,7 @@ int afs_merge_fs_addr6(struct afs_net *net, struct afs_addr_list *alist,
 	if (alist->nr_addrs >= alist->max_addrs)
 		return 0;
 
+	memset(&srx, 0, sizeof(srx));
 	srx.srx_family = AF_RXRPC;
 	srx.transport_type = SOCK_DGRAM;
 	srx.transport_len = sizeof(srx.transport.sin6);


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
