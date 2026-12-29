Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517972;
	b=yU3B9/fRMMsNaAF2WpKDlnd1ZA1cWAb9T2M7a1hL+A8GSD/Teer2EE5JI19CZiHSGmId
	 3Zjz5pRqRrRwaqB6jJY2wd0yU8SzOPOoBo38mq1/PO+EVfsJvNkQn3iyopIlCDb0PHMIR
	 I8TTgd7Q506lCe3EocAQ4sF/fsTQj1WJdhzzceyQylhqF/xAB/JF7aujyGMKRHYtwAd2z
	 7tHPQIf44vxZ18C56yt9CrdFu52XJ25v53H5PK0W9w7mYD5wqLFPcDgZXFd9R75fgQXdO
	 GOseuibsKvQ4GhbsYZGJXVc0Gxv5AKVL0ve1Wez1iDCypb8G4ZSJQCibgdYbesWFbAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=q41Lh7ukWRmHjqOzySiqTQkE5GVwKukB7kReFwnHO4A=;
	b=MBOyW4CsPGxPpHcGxWPAkhOWjPg4eZumlvyTHuzvWMHv6mzdEfPih/LoGiKfxpvpVL1Z
	 F3ONw4SapLybaf5+bX9f3OL83sirWm7LDqWhe4gPjo+NTbrJefQ906TKQ1Kd6avnn2Q8Z
	 VYbGWvMn7HnJGRYG4hYMPDe6s07gY/DDZc0PHf1Rhwzxn8WcYWNb46y8OQmJ43qVguy7q
	 /QHISpyw7cTz7eJag3dAwFocbgXlrfbOGYnMQdiUd7TcQ6vzRjeEogALrWtnHNspe2WQA
	 nXMtefVE4dK22g2g2B/ufR9R6RHEb3FgL2SyHM0a8HAPflFoh21cmGp0bT/3SKI26HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPmoMgQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2022D606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 04:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPmoMgQ1
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8E2A71F000D9;
	Tue, 29 Dec 2026 04:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798517971;
	bh=q41Lh7ukWRmHjqOzySiqTQkE5GVwKukB7kReFwnHO4A=;
	h=From:To:Cc:Subject:Date;
	b=nPmoMgQ1t3rWc2QLGyGSOZzImYD2jhINkVZUt5SSXsO6YWcRLLteogESke1J+vTR0
	 WgGdHoIdbOpvsISevl+WAep9Qi6TyriLTDeavtI9QNJGa5gi1Yfm/Sm61IfRRaTPLp
	 PmRGg1Dsr1pZ7guuMn/Eu28JGlmXCK+IXOnPw3/7AsqSrcvNBhtyXV2K+irA6IKqcP
	 iGjhe+8uGbC9djVIjUdERbpGHp3/VStBbdfc0tqMbQOVTGIYJgIbNwyyCbk186Jt8M
	 7Y4M6i5gpOJ/u3qJlemNQIO4+v/AFZnLhVuZHGvZrXhbMwI20JFcbey3nzHPhlMB3F
	 9kytZeM73wZpA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] tipc: validate header and payload lengths in tipc_disc_rcv()
Message-ID: <6a43da52-44ea-43d4-b673-ab892ae8ee8e@mail.kernel.org>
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
Date: Tue, 29 Dec 2026 04:19:31 +0000 (UTC)

Before dispatching a non-sequenced LINK_CONFIG discovery packet to
tipc_disc_rcv(), tipc_rcv() only calls tipc_msg_validate(), which ensures
the header size is between MIN_H_SIZE (24 bytes) and MAX_H_SIZE (60 bytes)
and that skb->len covers msg_size(hdr). It does not verify that the
discovery header is MAX_H_SIZE bytes long or that the payload contains a
16-byte node identifier when TIPC_NODE_ID128 is set in
msg_node_capabilities(hdr). As a result, tipc_disc_rcv() reads
discovery-only header fields such as msg_peer_net_hash(hdr) and
msg_sugg_node_addr(hdr) before skb_linearize() or any discovery length
check, can read past a short header via msg_media_addr(hdr), and copies
NODE_ID_LEN (16) bytes from beyond the message via msg_node_id(hdr) when
TIPC_NODE_ID128 is set. Passing the resulting uninitialized peer_id through
tipc_node_check_dest() and tipc_node_create() into tipc_nodeid2string()
triggers "BUG: KMSAN: uninit-value in tipc_nodeid2string".

Defer all message header reads in tipc_disc_rcv() until after
skb_linearize(skb) and reject packets where msg_hdr_sz(hdr) != MAX_H_SIZE
by freeing the skb and returning. When TIPC_NODE_ID128 is set, verify that
msg_data_sz(hdr) >= NODE_ID_LEN before copying peer_id, also freeing the
skb and returning on failure. Also defer reading tn->legacy_addr_format
until just before it is passed to tipc_in_scope().

Gating the NODE_ID_LEN check on TIPC_NODE_ID128 preserves compatibility
with legacy peers that send a MAX_H_SIZE header with no node ID payload and
fall back to formatting src into peer_id. Checking msg_data_sz(hdr)
prevents trailing link-layer padding beyond msg_size(hdr) from bypassing
the check, while tipc_msg_validate() has already ensured that msg_size(hdr)
>= msg_hdr_sz(hdr) and skb->len >= msg_size(hdr).

Fixes: 25b0b9c4e835 ("tipc: handle collisions of 32-bit node address hash values")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+297acaecb19717d7cc1b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=297acaecb19717d7cc1b
Link: https://syzkaller.appspot.com/ai_job?id=336ace75-0748-4d5b-bfc9-7f052c9df93d
To: "David S. Miller" <davem@davemloft.net>
To: "Eric Dumazet" <edumazet@kernel.org>
To: "Jon Maloy" <jmaloy@redhat.com>
To: "Jakub Kicinski" <kuba@kernel.org>
To: <netdev@vger.kernel.org>
To: "Paolo Abeni" <pabeni@redhat.com>
To: <tipc-discussion@lists.sourceforge.net>
To: "Tung Quang Nguyen" <tung.quang.nguyen@est.tech>
To: "Willem de Bruijn" <willemb@google.com>
To: "Jon Maloy" <jon.maloy@ericsson.com>
Cc: "Simon Horman" <horms@kernel.org>

---
diff --git a/net/tipc/discover.c b/net/tipc/discover.c
index b9d06595b..4453dd8be 100644
--- a/net/tipc/discover.c
+++ b/net/tipc/discover.c
@@ -196,20 +196,15 @@ void tipc_disc_rcv(struct net *net, struct sk_buff *skb,
 		   struct tipc_bearer *b)
 {
 	struct tipc_net *tn = tipc_net(net);
-	struct tipc_msg *hdr = buf_msg(skb);
-	u32 pnet_hash = msg_peer_net_hash(hdr);
-	u16 caps = msg_node_capabilities(hdr);
-	bool legacy = tn->legacy_addr_format;
-	u32 sugg = msg_sugg_node_addr(hdr);
-	u32 signature = msg_node_sig(hdr);
 	u8 peer_id[NODE_ID_LEN] = {0,};
-	u32 dst = msg_dest_domain(hdr);
-	u32 net_id = msg_bc_netid(hdr);
+	u32 pnet_hash, sugg, signature;
 	struct tipc_media_addr maddr;
-	u32 src = msg_prevnode(hdr);
-	u32 mtyp = msg_type(hdr);
+	u32 dst, net_id, src, mtyp;
 	bool dupl_addr = false;
+	struct tipc_msg *hdr;
 	bool respond = false;
+	bool legacy;
+	u16 caps;
 	u32 self;
 	int err;
 
@@ -219,10 +214,29 @@ void tipc_disc_rcv(struct net *net, struct sk_buff *skb,
 	}
 	hdr = buf_msg(skb);
 
-	if (caps & TIPC_NODE_ID128)
+	if (msg_hdr_sz(hdr) != MAX_H_SIZE) {
+		kfree_skb(skb);
+		return;
+	}
+
+	pnet_hash = msg_peer_net_hash(hdr);
+	caps = msg_node_capabilities(hdr);
+	sugg = msg_sugg_node_addr(hdr);
+	signature = msg_node_sig(hdr);
+	dst = msg_dest_domain(hdr);
+	net_id = msg_bc_netid(hdr);
+	src = msg_prevnode(hdr);
+	mtyp = msg_type(hdr);
+
+	if (caps & TIPC_NODE_ID128) {
+		if (msg_data_sz(hdr) < NODE_ID_LEN) {
+			kfree_skb(skb);
+			return;
+		}
 		memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN);
-	else
+	} else {
 		sprintf(peer_id, "%x", src);
+	}
 
 	err = b->media->msg2addr(b, &maddr, msg_media_addr(hdr));
 	kfree_skb(skb);
@@ -245,6 +259,7 @@ void tipc_disc_rcv(struct net *net, struct sk_buff *skb,
 		disc_dupl_alert(b, self, &maddr);
 		return;
 	}
+	legacy = tn->legacy_addr_format;
 	if (!tipc_in_scope(legacy, dst, self))
 		return;
 	if (!tipc_in_scope(legacy, b->domain, src))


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
