Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450405;
	b=W3Z0hU23Ls2GbAf+WZekB7++8pSZlmUxcng9JriPbNaVYue1QMpgfIP9iT4OGvFqGfhx
	 koSN4CcsQ8AExQY9P/Kr1snq3CWjq9ycahF8hOYe0bhyW7nhl8iSBhbvR3BXjr/Qm2Z1+
	 UCWFW3Cb+ZNNAW4/hdaAlJyTM/ty3r4jW34mkRBM5fkWJ1Ano+oE0PeYItVr7hc8w/J/4
	 gPntf3AJsBZQI6rWIXIcVU9nktAfjmxg3vwbdUsmltfvpyGd84TbmB2sWTwG7UvLQQthg
	 ZFQXOkU9W0D1nYmE+rzV5O5CFBr1v8x4qDP8PDS1lJRWx8l5N4ZDOIS7thJKt5JLZ8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6vtEjQF0fBI2Rfll7MolXcmWDwm78AnxHzZy+0XDWcs=;
	b=kHf0HS+BYBTIY4bIVx852ABMEQnxZEvNvam1KI5taVzbb9smsF/16l3lY9wsj5gn7B6j
	 A0o8PyNXshRVw8PKLXMNLla75u5m06vPoxSQjA3xfXduWMsKPQ/Czsg0q+Y7A4oZgY1OQ
	 R7v/vh0k1EMCj99XMIcD8OCwSZxFWLwMzZmMc+8IiuCFNs+qEm3UYH2LLtF68l/7294Eb
	 XMu0MavPA52A5fQP8E2tu898glx4bj82PnexBqlkR5VvtHdmMWv1aj8NIzfQSip+V0MS9
	 /A7iQSMhqGuiyCiqJi62R7jxYU8vZwaQbnu1oBDGAdxV0ujGmXRXbwJNb83yqRfBfCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XNmKl1yD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933D0606A682
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 09:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 933D0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XNmKl1yD
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86672d0af34so2341353a34.3
        for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 01:33:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450403; cv=none;
        d=google.com; s=arc-20260327;
        b=bWhx4pUo/P8rhBbBkYWThr0+1RInjT4oDVL83ZA9ouhX+hAxPlgbNSghandv+uN9cm
         TWTqXg0BfGd2zUi29EFGV6OcFIRscXQX8k+nMZ9wZIXYHzZmhr6tp34eF2jAL1HXVg/q
         6Qh/n3t92JalSzlHSbTd1SkudguSOw/DX6lbLtONHofb/XNGe3d8hlDOGrEHkIpwhGt+
         W91IDRtOPUaHSLFcjpBn+CxmQSfmrbHkaAYNYpW2WJIsMRbG/nYKLxyj0SDufA/bV18M
         fI2Ckg3jbBX4wAMqJObtW98bgMiBqCs8S0Ge26puPzdg+pPe8bT9LLOeRgvpS5RQfxUT
         KoIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6vtEjQF0fBI2Rfll7MolXcmWDwm78AnxHzZy+0XDWcs=;
        fh=RsdK1dEbzgx6kMBQ2DgzTCVO96Tu8Th6atVVGiqijaE=;
        b=iuAg9H3nJJJUTnL0AVQm8oY00rAA0ZC9bfwizguGG2fltc8uJfQLzDhju4y2eXUFM+
         B3dgBeGHLEYqDZLum6W76fQjETLN/gep9pKy38sMGI7yF7ReycVULqsuNx7A6g/jleJx
         yLkXuAjYmnNTyaJUcswIqiDrRsEvPzT4u00eSmxPNBzZEVdOASHIyO4pkU/5krgM51wf
         1n2Xlg2uL+fZg4hUqfntTIDHpp9rsF13gJ3KXkg1HhX49W30vqn/gNHb88ew+WmvPGEm
         TmVhi+DscYhpuHW2uUO7wwZTk29RJ1NlDeNveWdfU6CtDRyzFjE7G5hqrapR5GetjAmB
         be0Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798450403; x=1799055203; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6vtEjQF0fBI2Rfll7MolXcmWDwm78AnxHzZy+0XDWcs=;
        b=XNmKl1yD1SzykRnlas/8T95e30RNjoK9rBg40oYMBIlZGAIP1RR5JnIiXITFFvsZL+
         BxjD+7PNZ0MicoEA3zord9EuTqQQO+zW+XQMIC7Rc54959bN3GQaDGok5525MObuArTe
         pvdmkfdz3B8BkogWI81tdcAjhuWV4UA24c8boVqdxXEWlq+Wfa1xHdIs5xnjGRZ+dCNY
         1yHyP18VinT95OEIMXJG+ki6IUq6FWp7o7brYx35LdtwUIsFHtP9EhUlTe789aDhKYcf
         XTAW7Hn8YP8MBYcmWDUqcppEdSvJhSqrikgepzuEwNOF5gmIYVyUHIfKcXixW8TE8NKg
         aJMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450403; x=1799055203;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6vtEjQF0fBI2Rfll7MolXcmWDwm78AnxHzZy+0XDWcs=;
        b=VWQtmvlckZlPgg9PAZF0kmfPKFK4yD7bLGopWi7dwQQkFiRx4LXUvmDGxjxj+7ejG9
         fQJokEUXHdw0tbOeYftjaV8Frd1sKnB6wIH3anpGeTSMP0E3xeRT4OtuO1Tl1cR8SwFi
         gs54l5JNkewtfplvy/7TJrrze6tQjRo1to4klM0Tu4XwPeueQ4yGWtfcibZauzNN2HYd
         WuGBzS1Q2RfeepXytb2oT8ZyuxrXiW9WauoTagF00Ga/Ce0gfDpzHbEL9naf+NYFG3s4
         nu1fmrjSoBW6JIYtF150BYr6uvfxc8H07yiYc7FVjlh3dqF9Wr9kSP5/4kHCbIq1G8Pv
         nwOg==
X-Forwarded-Encrypted: i=1; AL+hErHYjZlzwxlU9iK9PY5dM6FvSHHvZqlBk+JeKz1NOCXc4SQ8OG0m8S3dtuKwHmRaW6LQUlWIn3I=@lists.linux.dev
X-Gm-Message-State: AB4q+uEXV+qcY1ikeN+kxRHXPGfIUhJkeuoNzQmc5FATUpIxEFTgv7Kx
	OCRWGqCXp5iLoa9cBnD6MuJhkw38R4pgpi6VaRqZQse4a7p0dROOLYkjgnz53Bp/+xpUGNLJSGI
	gHWHvqF1cmjI7In+w7ErHTfw/Z9rsH0Igfe8xFMYz
X-Gm-Gg: AZFdTZdiemd02pbUceLDE+6l4qpSLWGzZwBUhGRAnOFBvQTImShp4cntbr90vlcOptM
	D0vBNPNnlLzCHhN8B9m5gQC35jr6CmJDGAlFnp6Ra1712KcUT0q8QTtBK1jMm7w200aNwff0I2R
	Afw8q7EJhaDKDscptedrF10RtSnGcf5PZ2p4JCZMcix2me4tTbPCw9IoS20nhutD4+IjuMpKFSw
	YDan21JQP8OUx13nsWJ0ZfhNQlPFFWLLLXZr346WsKnJrJTf647GuK+ecqdEwARRJt6tSc+gMcq
	zp4FJAgn2Ff06LKR9+naSs+Y2ZTGevZ3VghxHz1Ye5iNaULdb9++tvfA6vQRQu2j3LemEHYoSDn
	lDrZ0rxx0BPhTIKADn5esQU19EKnpZteMZmuKIXc94u+IgUGL/geB2W7XBY/TA65F+dMnIdpq6L
	+g63DspSevgsoNaVo3NTD5yrIWohgX5H81khPL4TVUD+mj5XuJXUn/g3FCsl+Ql9dbGX5NATx99
	E8NtOBMF1A7H8sNZ+g=
X-Received: by 2002:a05:6820:22c7:b0:730:f716:e8b6 with SMTP id
 006d021491bc7-73ac61acc91mr10896814eaf.38.1798450402840; Mon, 28 Dec 2026
 01:33:22 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <fde67a4e-e3ed-4531-ae4b-05cdcccc45f7@mail.kernel.org>
In-Reply-To: <fde67a4e-e3ed-4531-ae4b-05cdcccc45f7@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Mon, 28 Dec 2026 10:33:11 +0100
X-Gm-Features: Aa3M54qPjpDPQE8Cecfi8vlCzkmrUjKXVYFNED1AxqdRZ6pHoDFOyzOtdnnZrjw
Message-ID: <CANp29Y7WqgQhCZ6MwYmy0W1fxw_NckYi=u=4q8_OKaA3sLhe9g@mail.gmail.com>
Subject: Re: [PATCH RFC] tipc: validate header and payload sizes in tipc_disc_rcv()
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Mon, Dec 28, 2026 at 12:35=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> tipc_msg_validate() only checks that an incoming TIPC message has a heade=
r
> length between MIN_H_SIZE (24) and MAX_H_SIZE (60) bytes, pulls that head=
er
> into linear memory, and verifies that skb->len covers msg_size(hdr).
> However, tipc_disc_rcv() assumes every LINK_CONFIG discovery packet carri=
es
> a full MAX_H_SIZE header and, when TIPC_NODE_ID128 is set, at least
> NODE_ID_LEN (16) bytes of payload. A malformed or truncated discovery
> packet causes tipc_disc_rcv() to read msg_peer_net_hash() (word 13),
> msg_sugg_node_addr() (word 14), msg_media_addr(), and msg_node_id() past
> the header or the end of the packet data. When uninitialized memory is
> copied into peer_id, it propagates into tipc_node_create() and triggers
> KMSAN uninit-value reports in tipc_nodeid2string() and in string_nocheck(=
)
> when tipc_crypto_start() formats the node name.
>
> Reject packets with msg_hdr_sz(hdr) < MAX_H_SIZE, or with TIPC_NODE_ID128
> set in msg_node_capabilities(hdr) and msg_data_sz(hdr) < NODE_ID_LEN,
> before calling skb_linearize() in tipc_disc_rcv(), reusing the existing
> kfree_skb(skb) error path. Defer reading the remaining header fields unti=
l
> after this check passes and hdr is refreshed following skb_linearize().
> Because tipc_msg_validate() already guarantees that words 0 and 1 (which
> hold msg_hdr_sz, msg_size, and msg_node_capabilities) are linear and that
> skb->len covers msg_hdr_sz(hdr) + msg_data_sz(hdr), these checks ensure
> that all discovery header fields and the 128-bit node ID payload lie with=
in
> initialized packet data.
>
> Outgoing discovery packets created by tipc_disc_init_msg() already use
> MAX_H_SIZE headers, and packets without TIPC_NODE_ID128 are still allowed
> to carry zero payload because peer_id is formatted from the source addres=
s
> in that case.
>
> Fixes: 25b0b9c4e835 ("tipc: handle collisions of 32-bit node address hash=
 values")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot
> Reported-by: syzbot+10c71a03551aaf404596@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D10c71a03551aaf404596
> Link: https://syzkaller.appspot.com/ai_job?id=3Dae9cac0b-8003-4ccc-be88-4=
5baff5dcb15
> To: "David S. Miller" <davem@davemloft.net>
> To: "Eric Dumazet" <edumazet@kernel.org>
> To: "Jon Maloy" <jmaloy@redhat.com>
> To: "Jakub Kicinski" <kuba@kernel.org>
> To: <netdev@vger.kernel.org>
> To: "Paolo Abeni" <pabeni@redhat.com>
> To: <tipc-discussion@lists.sourceforge.net>
> To: "Tung Quang Nguyen" <tung.quang.nguyen@est.tech>
> To: "Willem de Bruijn" <willemb@google.com>
> To: "Jon Maloy" <jon.maloy@ericsson.com>
> Cc: "Simon Horman" <horms@kernel.org>
>
> ---
> diff --git a/net/tipc/discover.c b/net/tipc/discover.c
> index b9d06595b..5f72511c3 100644
> --- a/net/tipc/discover.c
> +++ b/net/tipc/discover.c
> @@ -197,28 +197,36 @@ void tipc_disc_rcv(struct net *net, struct sk_buff =
*skb,
>  {
>         struct tipc_net *tn =3D tipc_net(net);
>         struct tipc_msg *hdr =3D buf_msg(skb);
> -       u32 pnet_hash =3D msg_peer_net_hash(hdr);
> -       u16 caps =3D msg_node_capabilities(hdr);
>         bool legacy =3D tn->legacy_addr_format;
> -       u32 sugg =3D msg_sugg_node_addr(hdr);
> -       u32 signature =3D msg_node_sig(hdr);
>         u8 peer_id[NODE_ID_LEN] =3D {0,};
> -       u32 dst =3D msg_dest_domain(hdr);
> -       u32 net_id =3D msg_bc_netid(hdr);
>         struct tipc_media_addr maddr;
> -       u32 src =3D msg_prevnode(hdr);
> -       u32 mtyp =3D msg_type(hdr);
>         bool dupl_addr =3D false;
>         bool respond =3D false;
> -       u32 self;
> +       u32 pnet_hash, sugg;
> +       u32 signature, mtyp;
> +       u32 dst, net_id;
> +       u32 src, self;
> +       u16 caps;
>         int err;
>
> -       if (skb_linearize(skb)) {
> +       if (msg_hdr_sz(hdr) < MAX_H_SIZE ||
> +           ((msg_node_capabilities(hdr) & TIPC_NODE_ID128) &&
> +            msg_data_sz(hdr) < NODE_ID_LEN) ||
> +           skb_linearize(skb)) {
>                 kfree_skb(skb);
>                 return;
>         }
>         hdr =3D buf_msg(skb);
>
> +       pnet_hash =3D msg_peer_net_hash(hdr);
> +       caps =3D msg_node_capabilities(hdr);
> +       sugg =3D msg_sugg_node_addr(hdr);
> +       signature =3D msg_node_sig(hdr);
> +       dst =3D msg_dest_domain(hdr);
> +       net_id =3D msg_bc_netid(hdr);
> +       src =3D msg_prevnode(hdr);
> +       mtyp =3D msg_type(hdr);
> +
>         if (caps & TIPC_NODE_ID128)
>                 memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN);
>         else
>
>
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/fde67a4e-e3ed-4531-ae4b-05cdcccc45f7%40mail.kernel.org=
.
