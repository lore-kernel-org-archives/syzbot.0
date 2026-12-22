Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965228;
	b=OvWVJnKsnT+cPeAzZ9hJjlZfwsZ+1FEWO4XFmUZiUTY6dgtMeguss8iWRQwcsqP99+GO
	 eeGjC8NFqIS07ZzTfcCRLqQj5YFqUvZnLMiq2XhQXLW9DSMixQbkKPf6QVka0D5xOKnPF
	 IeNiwhqnE8ULkFeuyqqF98oi8RmgKZ0hQHdFEGm4c/BMqr0CaVFSUTf7B8cRe7Uc2YiHJ
	 XlhS4g9CNGL92Sn+xJ9dVKqAaHLbPMbfyhv8qkaboZ/RowOv9erMSNOeLGSHh4wrXysWO
	 GZU8RrojlT2XGT3WxCA/UAJXTxPQD2+UNsmQqRQnZQ0eSqrBMBGEntLc8N8v8Z9Sc/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ORP4dtlnDctM5wmoxulZ51zhvE48CkxUlAzMIyaPrss=;
	b=Q2slozRCVxUj0vXOaK/eCYcarSFVMX5EbnjZ62R5iaJ9YjF/chIHYLnMrJHS+weI1DIJ
	 cEIdtQC/SBzoztTpbBBGcWQT445jLbb+rvvhTANhiZkOU4MGk1GeH2kESIyBjpKustcrb
	 +oiUpj5HEorTS087blJsEgrB8aPfoIOQRbBftEN2x8DCu+MplBYMzeoYSSby0HRtVPlid
	 +xMq5P6u1Co39DBOjNBoqnNqWrzotokcGAi2Nj4wgO0oASDYN265lEmxrUdbD/5MIVlCr
	 k4O9SSyU/VHjotrNSZunNhZ6b9mFCM/OkLOr+rSiB1OWVeFEvaltLnrnmXl145ujSVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3Aj5llZ;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E86606A31A
	for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 18:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E86606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3Aj5llZ
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56ac34384bso194163766b.0
        for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 10:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965226; x=1798570026; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ORP4dtlnDctM5wmoxulZ51zhvE48CkxUlAzMIyaPrss=;
        b=y3Aj5llZUtIQwCozlpigeyqdfg10U9RrdlG9Kjz9AnXYApxxreKwEzzc28lXOE0lzx
         KAaDvo8PPLSONXz36iNVdCG0YGa8Jycn9KiIoyWspYrcPzrRrWiXJv4y+9XhbaFE+yMv
         IXvmF/bwaG+94XIMlMykG4ZvtEtwSTekRvkvenbrnODthsSiyWvebQSZ8P+0OZbAXLMu
         oIf+Vct9VGiQHbxEB7IQVlBxkyfrK4k8l0vw8qUy5LlyybFfSJ7HjYOf0GTNoHeSLbuU
         +PLwzDWPcjUpph4Dy0A537IEvM39IxhFJ0cKmNkR6O1CTF9mM4jzdRHSDBng0fI3+a8H
         I2nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965226; x=1798570026;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ORP4dtlnDctM5wmoxulZ51zhvE48CkxUlAzMIyaPrss=;
        b=IkYhfp99LWU7DS5v5fnijNR1ETR45qsb7v4dj5YYtNmieWgn5YivbJTetXlM8QIbPB
         GBjSUE9rBt2jAcohFab0JCP8wHqeuSYkfLvM0ATG9zOiDRD7iMQgPSMHY+Vx9ijV/92o
         8yYv6MeIcN1CfFb3WWuTPGrb1CrdLl16iRVhYlw2t3ktwJHHOszhQi50tOhULCqhUMbK
         yCsahXiXWeOGJOKj/8FBHnkI7U7o/MXjoXWoK6s0m3XLwOgQ8N3Hkx1k/E45spa1pOQe
         WRtkyUXGYMykJlDa3mzdYs5/uoiWP+DT6zJNpm0LNME9ZukndUqD9uo4gFPk7edl952R
         iE1g==
X-Forwarded-Encrypted: i=1; AL+hErEBSabjZJQzFT/gA2o4LW6Yk/TGKeWAxqkqo8Nx20ofMP+SYqX6iebZj8uZFbR8kGWOuxDpmuM=@lists.linux.dev
X-Gm-Message-State: AB4q+uG/sdVZrRt+ny2z8W7qvO07TKjl8knBLC/z4/FKTU2yimwWSs69
	O/RYyz3LCHVg4z7uS96u/hBMwPwEgg8GjJkkjeI2TA0IOM/6478VewZi9okotw==
X-Gm-Gg: AZFdTZdsPBjUDNscCuDhcc0ptCKaWd5iMgiQ6jDZH4poQxXk916Qgi5KK9LVO2wX2iw
	wkuqH8FthMMcHrOAfWwnhNcbZ/ICPxg2/gx9bpTIi2z4CuUJp9F8PrM7+YPVJhcCd/9hej0uamC
	9X6XD+KPwaaTW7IjLZ2lfFu/x2UUX5p7q5Ov8Sf6YGWleC8VZif7OUeC5bMnHKfuyI+UvgR6qLs
	Iar4qNfZmi4rLg1e2q2Z5DAX6f4H0a0HsBThrcPHpPP+dvYgFQlmj9SY5+4RVQv3CbJ9ZebuPeU
	rBk/aYrmPLVqGpxHI42T1Y34i+nUxLL5Gw1XXpCPeGyvcnR9NDplymcHppcJA3PCbfi83GPlhPb
	6/G8YPRnYB/MX5CDHtv6QgQ7HqUcdFzycGM9/VyPcEc+7B90sjTSF4tIm3OPHJrT6033TwHHItT
	7HQdpTysfi94LtNaBMMIZJ+wQN6fYGoHg+C56yWbb923Lx3xTnKsj4gdtqSNZ8tOyIJkUYjOHBl
	sklGaVcny4dovROIUtS5MuYhhVOV3L1Juf7xHTs29JBLN1/5sexfNu4w6SrbH7IgztoK7w5vkpd
	d8FlLmhULkngZ5YFqcNXsGkOIlTn7y6VM7q1u/yqiVlcaB0wEn3DYSiHGnjo1rflWFVgS83UsS9
	il39HIt9PgeiFN4tQmss9PIan
X-Received: by 2002:a17:907:928b:b0:c55:5357:606e with SMTP id a640c23a62f3a-c59ea8264bdmr209991866b.32.1797965225876;
        Tue, 22 Dec 2026 10:47:05 -0800 (PST)
Received: from localhost ([188.146.172.28])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm268477166b.35.2026.12.22.10.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:47:05 -0800 (PST)
Date: Tue, 22 Dec 2026 19:47:04 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC] dm: reject empty request-based tables on bio-based
 devices
Message-ID: <g47uiyzaokll7r7rsgbzdqup7ovn66xfgleitjdyqkkokf7ooo@uvrirbpoman3>
References: <68b311bf-3ee8-468c-948b-8afecfe64768@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <68b311bf-3ee8-468c-948b-8afecfe64768@mail.kernel.org>

The dm-table.c hunk is the right fix for this report. Keep it unchanged and
drop the complete dm-mpath.c hunk; that hunk changes no-path timeout behavior
which the selected reproducer does not exercise. The assembled v1 patch is not
ready, and no runtime result is claimed for those complete v1 bytes.

An empty multipath table retains request-mode private state. Inheriting the
live bio table's public type hides that mismatch from table_load(), allowing
suspend to reach blk-mq requeue work on a bio queue where that work was never
initialized. Keeping the table request-based lets the existing compatibility
check reject the request-on-bio load.

Required changes:

- Code: Remove the complete dm-mpath.c change, including the relocation of
  enable_nopath_timeout() and the new timer_pending() guard. Keep the
  dm-table.c hunk unchanged.

- Commit message: Remove the no-path timer rationale and describe only the
  empty request-table admission defect. Keep generated-content disclosure as
  ordinary changelog prose, not as an Assisted-by trailer.

Formatter-owned metadata:

- Remove the malformed email-less Assisted-by trailer.
- Drop the obsolete Mike Snitzer <snitzer@redhat.com> duplicate while keeping
  Mike Snitzer <snitzer@kernel.org>.
- Add Cc: stable@vger.kernel.org as a commit trailer and a prospective
  moderation recipient.

Kind Regards,
BART CHRONOWSKI

On Wed, Dec 16, 2026 at 06:59:40PM +0000, 'syzbot' via syzkaller-upstream-moderation wrote:
> In dm_table_determine_type(), the request-based verification path
> overwrites t->type with the live table's type when the new table's device
> list is empty. If a bio-based mapped_device is active and userspace loads
> an empty request-based table such as a multipath target with zero priority
> groups, t->type is overwritten from DM_TYPE_REQUEST_BASED to
> DM_TYPE_BIO_BASED (or DM_TYPE_DAX_BIO_BASED). This bypasses the
> is_valid_type() check in table_load() and binds a request-based target onto
> a bio-based device whose md->queue->requeue_work was never initialized and
> whose bio mempools lack struct dm_bio_details padding. Subsequent suspend
> or path-failure handling calls dm_mq_kick_requeue_list(), triggering
> debugobjects and workqueue warnings on the uninitialized requeue_work (such
> as "ODEBUG: assert_init not available" and warnings in
> __queue_delayed_work() and __queue_work()). In addition, multipath_ctr()
> arms m->nopath_timer via enable_nopath_timeout() before table_load()
> validates the table type or initializes the device queue, allowing
> queue_if_no_path_timeout_work() to run on an unvalidated or rejected table
> when queue_if_no_path_timeout_secs is non-zero.
> 
> Remove the live_table type inheritance from the request-based path in
> dm_table_determine_type() while keeping the early return when the device
> list is empty, since DM_TYPE_REQUEST_BASED is the only request-based mode
> and preserving it ensures table_load() rejects incompatible bio-based
> devices while still allowing valid empty request-based tables. Also move
> the initial enable_nopath_timeout() call from multipath_ctr() to
> multipath_resume(), guarded by !timer_pending(&m->nopath_timer) under
> m->lock, so the timeout timer is only armed once the table has been
> validated and activated and existing timer progress is preserved across
> suspend and resume cycles.
> 
> Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty table is loaded")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+f6d204856e6c74e2d2e6@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=f6d204856e6c74e2d2e6
> Link: https://syzkaller.appspot.com/ai_job?id=b3bc5962-a8f3-4ff0-9b30-914550b98722
> To: "Alasdair Kergon" <agk@redhat.com>
> To: "Benjamin Marzinski" <bmarzins@redhat.com>
> To: <dm-devel@lists.linux.dev>
> To: "Mikulas Patocka" <mpatocka@redhat.com>
> To: "Mike Snitzer" <snitzer@kernel.org>
> To: "Mike Snitzer" <snitzer@redhat.com>
> 
> ---
> diff --git a/drivers/md/dm-mpath.c b/drivers/md/dm-mpath.c
> index d2e94b96d..4113e2072 100644
> --- a/drivers/md/dm-mpath.c
> +++ b/drivers/md/dm-mpath.c
> @@ -1259,10 +1259,6 @@ static int multipath_ctr(struct dm_target *ti, unsigned int argc, char **argv)
>  		goto bad;
>  	}
>  
> -	spin_lock_irq(&m->lock);
> -	enable_nopath_timeout(m);
> -	spin_unlock_irq(&m->lock);
> -
>  	ti->num_flush_bios = 1;
>  	ti->num_discard_bios = 1;
>  	ti->num_write_zeroes_bios = 1;
> @@ -1773,6 +1769,8 @@ static void multipath_resume(struct dm_target *ti)
>  		set_bit(MPATHF_QUEUE_IF_NO_PATH, &m->flags);
>  		clear_bit(MPATHF_SAVED_QUEUE_IF_NO_PATH, &m->flags);
>  	}
> +	if (!timer_pending(&m->nopath_timer))
> +		enable_nopath_timeout(m);
>  
>  	DMDEBUG("%s: %s finished; QIFNP = %d; SQIFNP = %d",
>  		dm_table_device_name(m->ti->table), __func__,
> diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
> index 48f25ab6b..a95a0ecc0 100644
> --- a/drivers/md/dm-table.c
> +++ b/drivers/md/dm-table.c
> @@ -983,16 +983,8 @@ static int dm_table_determine_type(struct dm_table *t)
>  		return -EINVAL;
>  	}
>  
> -	if (list_empty(devices)) {
> -		int srcu_idx;
> -		struct dm_table *live_table = dm_get_live_table(t->md, &srcu_idx);
> -
> -		/* inherit live table's type */
> -		if (live_table)
> -			t->type = live_table->type;
> -		dm_put_live_table(t->md, srcu_idx);
> +	if (list_empty(devices))
>  		return 0;
> -	}
>  
>  	ti = dm_table_get_immutable_target(t);
>  	if (!ti) {
> 
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> -- 
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).
> 
> See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
> 
> -- 
> You received this message because you are subscribed to the Google Groups "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller-upstream-moderation/68b311bf-3ee8-468c-948b-8afecfe64768%40mail.kernel.org.
