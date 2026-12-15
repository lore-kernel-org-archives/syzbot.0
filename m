Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323740;
	b=wcMCsxnxpVS9kwYCEJQocNCqY7XTHJoG8DhUdAXmhoxLb/pHKq4DNtfCtKmmh51nw2e8
	 phwRgwzDmXIotBbWsyUn+bJKQDBBi2IX4EMCsWPsPJz+aCJLm8STKbIySAp8oWCYVuVjc
	 Z65U8M+rSpQRw1QTncmjaWiEVeuFz2QL5KZOJ6v/XXK9zEox5GZbGwZ3qhDikVGypeGtC
	 ZvkOeTRKghGHYLRapZvcQ6xDERdEQcXouvsI4oqbWP/dlac/rigV62j6L+K4h59v29BeV
	 im0Aiqq2nveayk5LCj+W8mm4usKWNGVughL0UWtGIS/uT7OiTMt4kTw+aHn8C6NCCiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6rbRYcjGstZcIS1KZdOzKA/yhLuXhEhcaY4lUoL3jig=;
	b=PfoikeXOxWLhd+54qOBi9m7m+aBmmg1bPo8QJ3QM2L+xo49QNXmOoHK+BRCQwm1oLfoo
	 5c+YXD0k0O+RvOv2rW3mUOMFR3KY8EAi5Hik0yM4y0iunVlb8ELmOwLPBhCBBBP1yI9KO
	 3xBCjkJ+w9UiU0rXRUyGg/rBic36y0R9rXX07l07GkjJaR3RIPlzTGktJuKNlKkoNL/g3
	 U1QCwZA1/LZvf0n1Ws7/kSx3kNvj3d64QpxrtCio1Q9jfbE2LNC0HYIkkwnzrUTi02u8B
	 Jmnh5DlC0SH+Iw0jhiUV6PWRJVBDIH3ttfRZ8ckKHBLPWSgHrOpqBQYxexi1Qt2TiDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iCtGbNZf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C57606A31D
	for <syzbot@lists.linux.dev>; Tue, 15 Dec 2026 08:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iCtGbNZf
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71c60b5442fso325741eaf.3
        for <syzbot@lists.linux.dev>; Tue, 15 Dec 2026 00:35:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797323739; cv=none;
        d=google.com; s=arc-20260327;
        b=pjOVDgerq9Twe4+atmqL9X4GAlJLcOugeMzDn4GoSDeeoDhxxtmcY4q2sU7zpMKnE9
         o3jrqu7BY8XpDrrDOVkjFxyo6PzCF7G8wjQlEdIVrQoZdTQeR7imUEwSLxotZML2yggX
         hJlpFsY17EHMu7cEkw8hpcUVttCdnuwqxFrE9jBAMr3UIednj4s2uOrBKmq0d/BYn46/
         pdD0RlbdzexOlhIxikfz8vDkaWDbrF+FL4AAPWH5pxFqYe+1G1RtUsVRjQOiwpjWGHjL
         aS3jmELkj9SpBslKESzqnvf3aboz1WgmjWpBT5d9yYZsKoUxhJ6Ovo1yQmLKIe7esCOe
         5lVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6rbRYcjGstZcIS1KZdOzKA/yhLuXhEhcaY4lUoL3jig=;
        fh=UubyPBjKCLyMrAKJ4FGsOkSH8Hi4q0WQc2clOWWQSmo=;
        b=qYJ2e0PGX4SFIEEi6nNbQ58ddGecBQGSV0vQGTiPe6e9FB2EodAXBUaKZcA+Lk7Y1u
         IhBVnl7Cpw0cGWn+QQmfFJSYKdETKXhV2t1sqQ4oFxCbrTsa0JYutLDTL18smsRr2JaN
         YJh8MQRtN7nHxaPKAXzP1uWP5ySUlf0MsaKHzlsT3BjBkuZEFobpqZlotk+ydDzNTtoU
         +stR2JKrJw67Su/9Cx/b3YNaSTxAf2eWEo3k58Sm1nElD2UGROEWzY+xlKGeyoPP7/4c
         rai3uGPhuKP2mAnYS1prJT6DCaGyDO0OM+IADqpMMw3L1c+wtxkSw8OmFTqhEEOVhoRt
         jLYQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797323739; x=1797928539; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6rbRYcjGstZcIS1KZdOzKA/yhLuXhEhcaY4lUoL3jig=;
        b=iCtGbNZfgmaBjjznk89XeYCndRhKPmRahNuwyLxGnV1qDYxkADn0crhrWfWNC3+X10
         5p34JCL5FF9Yt2sSpmzltTkViMyybZaGQESSc78U9zej0do7EeaujtIOtTr1241/kgea
         M/JiR3TFDbHb6OSgUTGjooBl4egVQy6aumzxXIVBH6YvYDksLA7ePqp+/5UsZEGh8Qgf
         XRYXnz8iaczQqC3wSGLGmmGjNIw4ceXTWxfKaIMWR8v2nEqnO90D+Xs3CkO/SkufdNYL
         PkWsoxV1IIZ5UJBkGOkJEVp0PG5eS6GbSXL9sN8d2eEp6eaJesaucwlEzeCtA5RPZnMm
         57/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323739; x=1797928539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6rbRYcjGstZcIS1KZdOzKA/yhLuXhEhcaY4lUoL3jig=;
        b=B6nKwvz+5RLdYIZF0h/AcxOoLGarN67YBu2Dud5ZBpoeoAhxPLYkv5dpy5b0khXzZo
         TUCLa80rvLtc3KZxcr2UMPtCXqtubiRTJq5eqgsuWCghqjq1cwLwa78DN5Eiu19EMdfX
         Djd7nSMnePUw1FwiYPLtragiJScHnhwzQe4Ov+fqRtQ+EQq1BumzLlBPDClHz+ydOpTY
         3JAJSRNDFs2ByX8+MjxwRNA9QgfXpCv8okIeuEJeJbqTlGEVXNo+IdTuMhUyBX8aa76E
         Rlc963PJs8UG1KlXuVdydBksuAC/KxPTg8uI/jPPJKngVZTkTJB3ElJpnqj06Z9qxQCz
         MyCg==
X-Forwarded-Encrypted: i=1; AL+hErHLdQm+YMRn62/a1nsRN8CgSKneGI1JQQz1gvR/Hgt+g0xnmbE6lWaYxhtVPctw+rt/mSGpmIU=@lists.linux.dev
X-Gm-Message-State: APuU4Z9E1EzT9jSWlqtrhhIzCiW6iew4Kt0E8qthlbKne9geCICwNlFh
	D/sP0V+wY4M/nfyLdINpOiY1QEmz5s8vL56gtuRSOwx7mmVPD5hbJHzl9RnIGgUXzXHUQSvFk3u
	8jl438RBKz3hFmF572st+nbrA6/fNmeAM9mItcNpr
X-Gm-Gg: AZFdTZe+jw0JcyGqLM/F/wnXVPr+iOSlBj2HgRSDFy9JCXw/Bkv/ZS6C2vTsGNL/E8A
	bYt/JulrxB+Y1JKgTFyvAGdqkoV9BgpKGShf7iT3tGiU1cErb+2S5t/EDzU7aVL7Kc+2gsouzji
	69LnoU5r4h722BsSJ7FP2Rcny+UXDNWor2XQiZGihD4UtUmgpawWGjLigP0hYTSIHeObQvXZ/rm
	slvw1OrU3nv3dcQ+1HrHgzpB1Qm5o3ce0S1eRck3c2zLuoSm32ZdgT3iQkck6AlgIsUKxaO7KqO
	kZaEkdr6IOZpFHv17Ps3SJDlBpsGzo/Xz0F/t0yIVEyXdFd4zMVd/47328G/1D+Tt45tV3OyYtY
	1RE0CL1WmZL/OWGCFOJG6yb8WyDGVbnfNTZN6hcA9xK7Pk0r3rL6WEfLTzKa6Dekr/RLuw7vwvd
	JXeyiODM7N0sNxKg3jrCRULxqlvDW0fENArOdPcIU02i0APviuKfWWSfMOKsLviS2c1zzQ6jIFw
	8AJ+x99JPHg0a6d1m0z3qrmMIJTzQ==
X-Received: by 2002:a4a:e907:0:b0:71c:af56:710a with SMTP id
 006d021491bc7-71dfa184582mr972968eaf.50.1797323738566; Tue, 15 Dec 2026
 00:35:38 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <a3e72f50-8ffe-464a-9413-77bcc703a7f5@mail.kernel.org>
In-Reply-To: <a3e72f50-8ffe-464a-9413-77bcc703a7f5@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Tue, 15 Dec 2026 09:35:27 +0100
X-Gm-Features: Aa3M54pUtODugViOOMgXDr5_9qdrP7nYVJAqeh8wXb9zUm39s97L7Bx3vh4q76Y
Message-ID: <CANp29Y5U2xozMWcAzTgEH0yKLC4yWRoZ37xgVn1=64b6pGAzzQ@mail.gmail.com>
Subject: Re: [PATCH RFC] block: handle elevator_change_done() error in elv_update_nr_hw_queues()
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold


On Tue, Dec 15, 2026 at 2:53=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> When updating the number of hardware queues in
> blk_mq_update_nr_hw_queues(), elv_update_nr_hw_queues() reattaches the
> previous I/O scheduler via elevator_switch() and then calls
> elevator_change_done() outside the queue freeze and q->elevator_lock.
> Inside elevator_change_done(), elv_register_queue() calls kobject_add() t=
o
> expose the iosched sysfs directory, which can legitimately fail with
> -ENOMEM under memory pressure. Because elv_update_nr_hw_queues() wrapped
> elevator_change_done() in WARN_ON_ONCE(), a kobject registration failure
> triggers a kernel WARNING at block/elevator.c:716 even though
> elevator_change_done() already cleans up and falls back to the "none"
> scheduler via elv_exit_and_release().
>
> Remove WARN_ON_ONCE() around elevator_change_done() in
> elv_update_nr_hw_queues(), since WARN_ON_ONCE() must not be used for
> conditions that can legitimately happen such as memory allocation failure=
s.
> Instead, check the return value and log a pr_warn() message noting the
> fallback to "none", matching the error handling in elevator_switch().
>
> When elv_register_queue() fails, elv_exit_and_release() already freezes t=
he
> queue, tears down the scheduler under q->elevator_lock, frees ctx->res, a=
nd
> drops the kobject reference while leaving ctx->new non-NULL so the traili=
ng
> !ctx->new check in elv_update_nr_hw_queues() does not double-free ctx->re=
s.
> Because elv_update_nr_hw_queues() returns void and "none" is a valid
> fallback state, no further error propagation is needed.
>
> Fixes: 559dc11143eb ("block: move elv_register[unregister]_queue out of e=
levator_lock")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon syzbot
> Reported-by: syzbot+a0900e0475c9cda4d4ed@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Da0900e0475c9cda4d4ed
> Link: https://syzkaller.appspot.com/ai_job?id=3Dcf789d60-e4e0-4fa6-a07d-3=
39f74b1a51c
> To: "Jens Axboe" <axboe@kernel.dk>
> To: <linux-block@vger.kernel.org>
> To: "Ming Lei" <ming.lei@redhat.com>
>
> ---
> diff --git a/block/elevator.c b/block/elevator.c
> index 66edf1a57..01efd333f 100644
> --- a/block/elevator.c
> +++ b/block/elevator.c
> @@ -712,8 +712,12 @@ void elv_update_nr_hw_queues(struct request_queue *q=
,
>                 mutex_unlock(&q->elevator_lock);
>         }
>         blk_mq_unfreeze_queue_nomemrestore(q);
> -       if (!ret)
> -               WARN_ON_ONCE(elevator_change_done(q, ctx));
> +       if (!ret) {
> +               ret =3D elevator_change_done(q, ctx);
> +               if (ret)
> +                       pr_warn("elv: switch to \"%s\" failed (%d), falli=
ng back to \"none\"\n",
> +                               ctx->name, ret);
> +       }
>
>         /*
>          * Free sched resource if it's allocated but we couldn't switch e=
levator.
>
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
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
-upstream-moderation/a3e72f50-8ffe-464a-9413-77bcc703a7f5%40mail.kernel.org=
.
