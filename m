Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414515;
	b=hzKpa2eQ+n77YL8RDNi7Fxbu+YLuQCVB+IFPj6cjHNWMefD7S+sIJY4vuORnKlTfoIOZ
	 aPiVSJ0B6Df0ZLtHrlsf8CqQI2obnRkQO2sJIRnSFvkzZ0DVM19kNrrsL4rKBQp16+vDy
	 Pt4oPQdQWU7jsCCBIux92czP35Zr/RH8JhEmAO4NX2GZNeTv3iXkHuV7p8G5p8zfQe957
	 M+O6mJQNSLEX+wc2KO/YYGuX0QH2vZI3IBZ7gxcdIZSAnH8jc3LIhdiO9EbT8n7+CHzEp
	 n0MNtdcn/AwsgP6TyObgEMepUKtQIfK+UvKfGenOc61swvCwErEJb2BHUXY6J8Zx+PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=efA4V6rZXleQxk098piguQ2HLPzJBwwBgXaF80ob6kY=;
	b=x0A4RyRbEhIAyQTGMU2LLIHRLoIhFERoQlH6nRvLFQFLK03jQyFILXJUjD+5mvhycioI
	 jnz+6MkR9w8JEjA1rrCjMdf3BNQTbg9TfKXLy2haZKXoRaYuie6tyIyWPGsePArbB4HXu
	 ugwWly04kpYtCC0MKXwXTCsBS6vzNNAPewt7E5pMvY6pJIGCBBNNzGQNxFiMc3r7c2mPZ
	 i6LMBFqaIAGeuoJf/d7EzucCoEZ9MgzfTauUs6vGPjzp98Ugk4KWNXiiNchQpE371motl
	 DZlcTkCqJmNObG2zg+W9bs3Asf/kpeVSpAiSqw7AIrrtqRUgsslI9fgkv9WQZcq4V6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0ozcYkm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3B81D606A31F
	for <syzbot@lists.linux.dev>; Sun, 27 Dec 2026 23:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0ozcYkm
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 052BA1F000D9;
	Sun, 27 Dec 2026 23:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798414515;
	bh=efA4V6rZXleQxk098piguQ2HLPzJBwwBgXaF80ob6kY=;
	h=From:To:Cc:Subject:Date;
	b=i0ozcYkmkjzZgWoLWWW+FkNtsdfYxxwhNFxHja5Sp9fxEPNYtrF/I29ZKf+fsN4ur
	 bjwwkmed27r5gEOcQcaUl2edAgGpKIZbmCcxvPHhMq8RqsQX5L49IgiZeOGRzXkF6u
	 pW+QU7fJb7EVxPTLCkG/E+wGxwENMIFbUYkKMqzFF9L+EcZn61GIZgmnPz+TRXw3LE
	 Go5RZ7xVAtGOcI+ILc6RGWx/tlMkLep8Glg0icFl0/Qk6MUOr46r+u0tEPKmozQJg/
	 pWqYc/FYGVzp1+XVeLcxfTC3WXTb4MsSn/LJIws9uh6zc8QgazOwWj5AF4VTx4llGv
	 w3hkt9frAK7OQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] tipc: validate header and payload sizes in tipc_disc_rcv()
Message-ID: <fde67a4e-e3ed-4531-ae4b-05cdcccc45f7@mail.kernel.org>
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
Date: Sun, 27 Dec 2026 23:35:14 +0000 (UTC)

tipc_msg_validate() only checks that an incoming TIPC message has a header
length between MIN_H_SIZE (24) and MAX_H_SIZE (60) bytes, pulls that header
into linear memory, and verifies that skb->len covers msg_size(hdr).
However, tipc_disc_rcv() assumes every LINK_CONFIG discovery packet carries
a full MAX_H_SIZE header and, when TIPC_NODE_ID128 is set, at least
NODE_ID_LEN (16) bytes of payload. A malformed or truncated discovery
packet causes tipc_disc_rcv() to read msg_peer_net_hash() (word 13),
msg_sugg_node_addr() (word 14), msg_media_addr(), and msg_node_id() past
the header or the end of the packet data. When uninitialized memory is
copied into peer_id, it propagates into tipc_node_create() and triggers
KMSAN uninit-value reports in tipc_nodeid2string() and in string_nocheck()
when tipc_crypto_start() formats the node name.

Reject packets with msg_hdr_sz(hdr) < MAX_H_SIZE, or with TIPC_NODE_ID128
set in msg_node_capabilities(hdr) and msg_data_sz(hdr) < NODE_ID_LEN,
before calling skb_linearize() in tipc_disc_rcv(), reusing the existing
kfree_skb(skb) error path. Defer reading the remaining header fields until
after this check passes and hdr is refreshed following skb_linearize().
Because tipc_msg_validate() already guarantees that words 0 and 1 (which
hold msg_hdr_sz, msg_size, and msg_node_capabilities) are linear and that
skb->len covers msg_hdr_sz(hdr) + msg_data_sz(hdr), these checks ensure
that all discovery header fields and the 128-bit node ID payload lie within
initialized packet data.

Outgoing discovery packets created by tipc_disc_init_msg() already use
MAX_H_SIZE headers, and packets without TIPC_NODE_ID128 are still allowed
to carry zero payload because peer_id is formatted from the source address
in that case.

Fixes: 25b0b9c4e835 ("tipc: handle collisions of 32-bit node address hash values")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+10c71a03551aaf404596@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=10c71a03551aaf404596
Link: https://syzkaller.appspot.com/ai_job?id=ae9cac0b-8003-4ccc-be88-45baff5dcb15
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
index b9d06595b..5f72511c3 100644
--- a/net/tipc/discover.c
+++ b/net/tipc/discover.c
@@ -197,28 +197,36 @@ void tipc_disc_rcv(struct net *net, struct sk_buff *skb,
 {
 	struct tipc_net *tn = tipc_net(net);
 	struct tipc_msg *hdr = buf_msg(skb);
-	u32 pnet_hash = msg_peer_net_hash(hdr);
-	u16 caps = msg_node_capabilities(hdr);
 	bool legacy = tn->legacy_addr_format;
-	u32 sugg = msg_sugg_node_addr(hdr);
-	u32 signature = msg_node_sig(hdr);
 	u8 peer_id[NODE_ID_LEN] = {0,};
-	u32 dst = msg_dest_domain(hdr);
-	u32 net_id = msg_bc_netid(hdr);
 	struct tipc_media_addr maddr;
-	u32 src = msg_prevnode(hdr);
-	u32 mtyp = msg_type(hdr);
 	bool dupl_addr = false;
 	bool respond = false;
-	u32 self;
+	u32 pnet_hash, sugg;
+	u32 signature, mtyp;
+	u32 dst, net_id;
+	u32 src, self;
+	u16 caps;
 	int err;
 
-	if (skb_linearize(skb)) {
+	if (msg_hdr_sz(hdr) < MAX_H_SIZE ||
+	    ((msg_node_capabilities(hdr) & TIPC_NODE_ID128) &&
+	     msg_data_sz(hdr) < NODE_ID_LEN) ||
+	    skb_linearize(skb)) {
 		kfree_skb(skb);
 		return;
 	}
 	hdr = buf_msg(skb);
 
+	pnet_hash = msg_peer_net_hash(hdr);
+	caps = msg_node_capabilities(hdr);
+	sugg = msg_sugg_node_addr(hdr);
+	signature = msg_node_sig(hdr);
+	dst = msg_dest_domain(hdr);
+	net_id = msg_bc_netid(hdr);
+	src = msg_prevnode(hdr);
+	mtyp = msg_type(hdr);
+
 	if (caps & TIPC_NODE_ID128)
 		memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN);
 	else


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
